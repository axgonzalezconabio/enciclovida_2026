Rails.application.routes.draw do

  # Rails 8 authentication
  resources :passwords, param: :token
  resource :session
  
  resources :species, only: [:show, :index]

  # Rutas del buscador
  get "search", to: "search#index"
  get "autocomplete", to: "search#autocomplete"
  
  # Users
  resources :users, only: [:new, :create, :show, :edit, :update]

  # Friendly routes (opcionales, pero alineadas a Rails 8)
  get "/signup", to: "users#new"
  get "/login", to: "sessions#new"
  delete "/logout", to: "sessions#destroy"

  get "/profile", to: "users#show"
  get "/profile/edit", to: "users#edit"

  root "home#index"
end