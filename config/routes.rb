Rails.application.routes.draw do
<<<<<<< HEAD
=======
  get "expenses/new"
  get "expenses/create"
  get "expenses/show"
  get "expenses/destroy"
  get "trips/index"
  get "trips/new"
  get "trips/create"
  get "trips/show"
  get "pages/home"
  root "pages#home"
  devise_for :users
>>>>>>> 27ceddce96bdc1adfd50a1d7a182345851addf37
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/*
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest

  # Defines the root path route ("/")
  # root "posts#index"
<<<<<<< HEAD
=======

  resources :trips do
    resources :expenses, only: [ :new, :create, :destroy, :edit, :update ]
    collection do
      get :invites
    end

    member do
      get :settle_up
      get :invite
      post :add_member
      delete :remove_member
    end
  end

  resources :trip_groups do
    member do
      post :accept
      delete :decline
    end
  end
>>>>>>> 27ceddce96bdc1adfd50a1d7a182345851addf37
end
