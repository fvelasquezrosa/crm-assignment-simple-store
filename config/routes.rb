Rails.application.routes.draw do
  devise_for :admin_users, ActiveAdmin::Devise.config
  ActiveAdmin.routes(self)

  get "/products", to: "products#index"
  get "/products/:id", to: "products#show", as: :product

  root "customers#index"
  get "/customers/alphabetized", to: "customers#alphabetized", as: :customers_alphabetized
  get "/customers/missing_email", to: "customers#missing_email", as: :customers_missing_email
end