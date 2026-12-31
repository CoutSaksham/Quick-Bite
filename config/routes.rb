Rails.application.routes.draw do
  devise_for :users, controllers: {
    registrations: "users/registrations"
  }

  namespace :admin do
    resources :inventories
    resources :meals
    resources :ingredients
    root "admin#dashboard"
    resources :stores
  end

  root "root#index"

  get "up" => "rails/health#show", as: :rails_health_check
end
