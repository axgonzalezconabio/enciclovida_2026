module Catalogos
  class Especie < ApplicationRecord
    establish_connection :catalogos

    self.table_name = 'Nombre'
    self.primary_key = 'IdNombre'

    alias_attribute :nombre_cientifico, :Nombre
    alias_attribute :nombre_comun, :nombre_comun_principal

    def readonly?
      true
    end

    def self.buscar(termino, limite = 10)
      return none if termino.blank?
      
      # Buscar solo en el nombre científico
      where("Nombre LIKE :term", term: "%#{termino}%")
        .limit(limite)
    end
  end
end

