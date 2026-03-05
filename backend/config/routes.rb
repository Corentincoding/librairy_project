Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check
  namespace :api do
    namespace :v1 do
      resources :books, only: [ :index, :show ]
      get "health", to: "health#index"
      post "auth/login", to: "auth#login"
      post "auth/signup", to: "auth#signup"
      post "auth/refresh", to: "auth#refresh"
      post "auth/reset_password", to: "auth#reset_password"
      post "auth/reset_password/confirm", to: "auth#reset_password_confirm"
      delete "auth/logout", to: "auth#logout"
      namespace :admin do
        resources :books
      end
    end
  end
end
