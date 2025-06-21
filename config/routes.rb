Rails.application.routes.draw do
  resources :articles, only: [ :index, :show ]

  get "up", to: "rails/health#show", as: :rails_health_check

  root "pages#home"
  get "about", to: "pages#about"
  get 'contact', to: 'pages#contact'
end
