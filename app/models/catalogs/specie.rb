module Catalogs
  class Specie < ApplicationRecord
    establish_connection :catalogos
    self.table_name = 'Nombre'
    self.primary_key = 'IdNombre'

    # ========== INCLUDES ==========
    include Catalogs::AncestryPersonalizado

    # ========== ALIAS ATTRIBUTES ==========
    alias_attribute :id, :IdNombre
    alias_attribute :categoria_taxonomica_id, :IdCategoriaTaxonomica
    alias_attribute :id_nombre_ascendente, :IdNombreAscendente
    alias_attribute :id_ascend_obligatorio, :IdAscendObligatorio
    alias_attribute :nombre, :Nombre
    alias_attribute :estatus, :Estatus
    alias_attribute :fuente, :Fuente
    alias_attribute :nombre_autoridad, :NombreAutoridad
    alias_attribute :numero_filogenetico, :NumeroFilogenetico
    alias_attribute :cita_nomenclatural, :CitaNomenclatural
    alias_attribute :sist_clas_cat_dicc, :SistClasCatDicc
    alias_attribute :anotacion, :Anotacion
    alias_attribute :ancestry_ascendente_directo, :Ascendentes
    alias_attribute :ancestry_ascendente_obligatorio, :AscendentesObligatorios
    alias_attribute :nombre_cientifico, :TaxonCompleto
    alias_attribute :nombre_comun, :nombre_comun_principal
    alias_attribute :created_at, :FechaCaptura
    alias_attribute :updated_at, :FechaModificacion

    # ========== RELATIONSHIPS ==========
    belongs_to :categoria_taxonomica, foreign_key: :IdCategoriaTaxonomica
    has_one :proveedor
    has_one :adicional
    has_many :nombres_regiones, foreign_key: :IdNombre
    has_many :nombres_comunes, through: :nombres_regiones
    has_many :especies_regiones, foreign_key: :IdNombre
    has_many :tipos_distribuciones, through: :especies_regiones
    has_many :regiones, through: :especies_regiones
    has_many :especies_catalogos, foreign_key: :IdNombre
    has_many :catalogos, through: :especies_catalogos
    has_many :especies_estatus, foreign_key: :IdNombre
    has_many :estatuses, through: :especies_estatus
    has_many :especie_bibliografias, foreign_key: :IdNombre
    has_many :bibliografias, through: :especie_bibliografias
    has_one :scat, foreign_key: :IdNombre

    # ========== SCOPES ==========
    scope :solo_publicos, -> { left_joins(:scat).where("#{Scat.table_name}.publico = 1") }
    scope :solo_validos, -> { where(estatus: 2) }
    scope :solo_sinonimos, -> { where(estatus: 1) }
    
    scope :solo_especies, -> { 
      joins(:categoria_taxonomica)
        .where(categorias_taxonomicas: { nivel1: 7, nivel3: 0, nivel4: 0 }) 
    }

    scope :solo_especies_e_inferiores, -> {
      joins(:categoria_taxonomica)
        .where(categorias_taxonomicas: { nivel1: 7 })
        .where("categorias_taxonomicas.nivel3 > 0")
    }

    # ========== SEARCH METHODS ==========
    def self.buscar(termino, limite = 10)
      return none if termino.blank?
      
      where("Nombre ILIKE :term OR nombre_comun_principal ILIKE :term", 
            term: "%#{termino}%")
        .solo_validos
        .solo_publicos
        .limit(limite)
    end

    def self.busqueda_avanzada(params)
      query = solo_validos.solo_publicos
      
      if params[:q].present?
        query = query.where("Nombre ILIKE :term OR nombre_comun_principal ILIKE :term",
                           term: "%#{params[:q]}%")
      end
      
      if params[:categoria_taxonomica_id].present?
        query = query.where(IdCategoriaTaxonomica: params[:categoria_taxonomica_id])
      end
      
      if params[:estatus].present?
        query = query.where(estatus: params[:estatus])
      end
      
      query.limit(params[:limite] || 50)
    end

    # ========== TAXONOMY METHODS ==========
    def taxonomia_completa
      taxonomia_hash.values.compact.join(' > ')
    end

    # ========== UTILITY METHODS ==========
    def readonly?
      true
    end

    def to_param
      [id, nombre_cientifico.parameterize].join("-")
    end

    # ========== STATUS METHODS ==========
    def valido?
      estatus == 2
    end

    def sinonimo?
      estatus == 1
    end

    def dame_taxon_valido
      return self if valido?
      
      estatus_rel = especies_estatus.find_by(estatus_id: [1, 2])
      return nil unless estatus_rel
      
      Catalogos::Specie.find_by(id: estatus_rel.IdNombreRel)
    rescue
      nil
    end
  end
end