Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  root "products#index"
  resources :products, only: %i[index show]

  resource :cart, only: %i[show], controller: "cart"
  resources :cart_items, only: %i[create destroy]

  resource :checkout, only: %i[show create], controller: "checkouts"
  get "thank_you", to: "checkouts#thank_you", as: :thank_you
end
