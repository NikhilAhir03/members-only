Rails.application.routes.draw do
  devise_for :users

  # Health check used by load balancers and uptime monitors.
  get "up" => "rails/health#show", as: :rails_health_check

  root "posts#index"
  resources :posts, only: %i[ index new create ]
end
