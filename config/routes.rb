Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  # root "posts#index"
  get "/api/games", to: "games#index"
  get "/api/genres", to: "genres#index"
  get "/api/genres/:id", to: "genres#show", constraints: { id: /\d+/ }
  get "/api/platform_families", to: "platform_families#index"
  get "/api/platform_families/:id", to: "platform_families#show", constraints: { id: /\d+/ }
end
