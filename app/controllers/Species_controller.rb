class SpeciesController < ApplicationController
  allow_unauthenticated_access only: [:show,:index]

  def index
    @species = Catalogs::Specie.all 
  end
  def show
    @specie = Catalogs::Specie.find_by(IdNombre: params[:id])
    unless @specie 
      redirect_to root_path. alert:"Especie no encontrada"
    end
  end
end