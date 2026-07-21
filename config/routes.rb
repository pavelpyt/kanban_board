Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check
  root "boards#index"

  resources :cards, only: [ :new, :create, :edit, :update, :destroy ]
  resources :boards, only: [ :index, :show ]
end
