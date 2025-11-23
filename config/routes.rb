Rails.application.routes.draw do
  root to: 'products#index'
  devise_for :customers

  get "/profile",      to: "customers#show"
  get "/profile/edit", to: "customers#edit"
  patch "/profile",    to: "customers#update"

  resources :products, only: [:index, :show]

  resource :cart, only: [:show, :update] do
    post 'scan', to: 'carts#scan'
    post 'apply_discount', to: 'carts#apply_discount'
  end

  resources :cart_items, only: [:create, :update, :destroy]
  resources :orders, only: [:new, :create, :show]

  namespace :admin do
    get 'dashboard', to: 'dashboard#index'
    get 'sales_export', to: 'dashboard#sales_export'
  end

  # route for returns/refunds
  resources :refunds, only: [:create, :index, :show]
end
