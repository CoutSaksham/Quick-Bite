Rails.application.routes.draw do
  devise_for :users, controllers: {
    registrations: "users/registrations"
  }

  namespace :admin do
    root "admin#dashboard"
    resources :locations
  end

  root "root#index"

  get "up" => "rails/health#show", as: :rails_health_check
end
