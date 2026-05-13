Rails.application.routes.draw do
  get "home/index"

  # Rails 8 authentication
  resources :passwords, param: :token
  resource :session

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