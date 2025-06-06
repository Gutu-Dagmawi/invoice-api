Rails.application.routes.draw do
  mount Rswag::Ui::Engine => '/api-docs'
  mount Rswag::Api::Engine => '/api-docs'
  get "/customers", to: "customers#index"
  get "/customers/:id", to: "customers#show"
  post "/customers", to: "customers#create"
  patch "/customers/:id", to: "customers#update"
  delete "/customers/:id", to: "customers#destroy"

  # Items
  resources :items

  # Invoices
  resources :invoices do
    resources :invoice_items, only: [ :index, :create ]
  end
  resources :invoice_items, only: [ :show, :update, :destroy ]

  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  # root "posts#index"
end
