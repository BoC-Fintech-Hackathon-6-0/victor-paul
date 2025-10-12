Rails.application.routes.draw do
  resource :session
  resources :passwords, param: :token
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  root "sessions#new"
  resources :homepage, only: [:index]
  resources :users, only: %i[ new create ]
  resources :cards, only: %i[ index new create destroy]
  resources :recycling_sessions,  only: %i[ new index ]
  resources :offers, only: %i[ index ]
  resources :user_offers, only: %i[ create]
  resources :coupons, only: %i[ index ]
  resources :rewards, only: %i[ index ]
  resources :profile, only: %i[ index ]
  resources :bins, only: %i[ index ]
  resources :client, only: %i[ new create index edit ]
  get '/success', to: "client#success"
  
  get '/api/add_tokens', to: 'users#add_tokens'

end
