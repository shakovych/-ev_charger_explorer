Rails.application.routes.draw do
  root "pages#home"

  get "about", to: "pages#about"

  resources :stations, only: [:index, :show]

  resources :networks, only: [:index, :show]
end