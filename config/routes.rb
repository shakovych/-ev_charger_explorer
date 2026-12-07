Rails.application.routes.draw do
  root "pages#home"

  get "about", to: "pages#about"

  resources :stations, only: [ :index, :show ]

  resources :networks, only: [ :index, :show ]

  resources :charger_types, only: [ :index, :show ]

  resources :amenities, only: [ :index, :show ]
end
