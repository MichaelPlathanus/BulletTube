Rails.application.routes.draw do
  resources :downloads, only: [ :index, :new, :create, :show, :destroy ]
  root "downloads#home"

  get "up" => "rails/health#show", as: :rails_health_check
end
