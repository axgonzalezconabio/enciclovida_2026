# app/controllers/search_controller.rb
class SearchController < ApplicationController
  allow_unauthenticated_access only: [:index,:autocomplete]

  def index
    if params[:q].present?
      cache_key = "search:#{params[:q].downcase}"
      
      @species = Rails.cache.fetch(cache_key, expires_in: 10.minutes) do
      Catalogs::Specie.buscar(params[:q], 20).to_a
      end
    else
      @species = []
    end
    respond_to do |format|
      format.html
      format.json { render partial: "results", locals: { species: @species }, layout: false }
    end
  end

  def autocomplete
    if params[:q].present? && params[:q].length >= 2
      cache_key = "autocomplete:#{params[:q].downcase}"
      
      results = Rails.cache.fetch(cache_key, expires_in: 5.minutes) do
      Catalogs::Specie.buscar(params[:q], 5)
        .pluck(:Nombre)
        .map { |cientifico| 
          { 
            nombre_cientifico: cientifico
          } 
        }
      end
      render json: results
    else
      render json: []
    end
  end
end