Rails.application.routes.draw do
  # Request routes
  resources :requests, except: [:destroy]
  # API Routes
  namespace :api do
    namespace :v1 do
      resources :requests, only: [:index, :show, :create, :update]
      resources :sermons, only: [:index, :show, :create, :update, :destroy]
      resources :videos, only: [:index, :show, :create, :update, :destroy]
      resources :jobs, only: [:index, :show]
    end
  end

  # Authentication routes
  get '/login', to: 'sessions#new', as: 'login'
  post '/login', to: 'sessions#create'
  delete '/logout', to: 'sessions#destroy', as: 'logout'
  
  # User routes
  resources :users, except: [:destroy]
  
  # Main resources
  resources :sermons
  resources :videos
  resources :themes
  resources :audio_tracks
  resources :text_notes
  resources :jobs, only: [:index, :show]
  
  # Dashboard
  get 'dashboard', to: 'dashboard#index', as: 'dashboard'
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  root "dashboard#index"
end
