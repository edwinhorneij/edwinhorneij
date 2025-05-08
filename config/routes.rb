Rails.application.routes.draw do
  resources :artwork_images
  devise_for :users
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  root "artworks#index"

  resources :artworks, only: %i[ index show ]

  # resources :articles, only: [:show]
  #
  # resources :contacts, only: [:new, :create]

  namespace :admin do
    # concern :deactivatable do
    #   patch :deactivate, on: :member
    #   patch :reactivate, on: :member
    # end

    root "artworks#index"

    resources :artworks, except: :show do # , concerns: :deactivatable do
      resources :artwork_images, except: :show, shallow: true # , concerns: :deactivatable
    end

    # resources :articles, except: [:show], concerns: :deactivatable

    resources :users, except: :show do # , concerns: :deactivatable
      member do
        get :edit_password
        patch :update_password
      end
    end

    # resources :contacts, only: %i[ index show ]
  end
end
