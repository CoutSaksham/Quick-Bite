Rails.application.routes.draw do
  devise_for :users, controllers: {
    registrations: "users/registrations"
  }

  namespace :admin do
    resources :inventories do
      member do
        patch :update_quantity
      end
    end
    resources :meals
    resources :ingredients
    root "admin#dashboard"
    resources :stores
  end

  root "root#index"

  get "up" => "rails/health#show", as: :rails_health_check
end
