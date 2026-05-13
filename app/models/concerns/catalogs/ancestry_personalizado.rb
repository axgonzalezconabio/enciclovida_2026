# app/models/concerns/catalogos/ancestry_personalizado.rb
module Catalogs::AncestryPersonalizado
  extend ActiveSupport::Concern

  included do
    # Obtener IDs de todos los ancestros (incluyendo el actual)
    def path_ids
      ancestry_ascendente_directo.to_s.split('/').map(&:to_i) + [id]
    rescue
      [id]
    end

    # Obtener ancestros como objetos ActiveRecord
    def ancestors
      return Catalogos::Specie.none if path_ids.empty?
      
      Catalogos::Specie.where(id: path_ids - [id])
                      .joins(:categoria_taxonomica)
                      .order(:id)
    end

    # Obtener el taxón raíz (el de nivel más alto)
    def root
      ancestors.first || self
    end

    # Obtener taxón padre directo
    def parent
      return nil if id_nombre_ascendente.blank?
      Catalogos::Specie.find_by(id: id_nombre_ascendente)
    end

    # Obtener taxones hijos directos
    def children
      Catalogos::Specie.where(id_nombre_ascendente: id)
    end

    # Verificar si es especie o inferior
    def species_or_lower?
      categoria_taxonomica&.nivel1 == 7
    end

    # Verificar si es género o inferior (para algunos filtros)
    def genus_or_lower?
      nivel = categoria_taxonomica&.nivel1
      nivel == 7 || (nivel == 6 && categoria_taxonomica&.nivel3 == 0)
    end

    # Construir hash de taxonomía (para mostrar en vista)
    def taxonomia_hash
      return {} unless categoria_taxonomica
      
      Rails.cache.fetch("species:#{id}:taxonomy", expires_in: 1.day) do
        {
          reino: find_ancestor_by_category('Reino'),
          filo: find_ancestor_by_category('Filo'),
          clase: find_ancestor_by_category('Clase'),
          orden: find_ancestor_by_category('Orden'),
          familia: find_ancestor_by_category('Familia'),
          genero: find_ancestor_by_category('Género'),
          especie: species_or_lower? ? nombre_cientifico : nil
        }.compact
      end
    end

    # Taxonomía completa como string (para búsquedas)
    def taxonomia_completa
      taxonomia_hash.values.compact.join(' > ')
    end

    private

    def find_ancestor_by_category(category_name)
      ancestor = ancestors.joins(:categoria_taxonomica)
                         .find_by(categorias_taxonomicas: { nombre_categoria_taxonomica: category_name })
      ancestor&.nombre_cientifico
    end
  end
end