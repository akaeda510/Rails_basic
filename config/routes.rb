Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Defines the root path route ("/")
  # root "articles#index"
root 'static_pages#top'
resources :users, only: %i[new create]
resource :profile, only: %i[show edit update]
resources :password_resets, only: %i[new create edit update]
resources :boards, only: %i[index new create show edit destroy update] do
  resources :comments, only: %i[create edit destroy], shallow: true
  collection do
    get :bookmarks
  end
end
resources :bookmarks, only: %i[create destroy]
get 'login', to: 'user_sessions#new'
post 'login', to: 'user_sessions#create'
delete 'logout', to: 'user_sessions#destroy'

namespace :admin do
  root 'dashboards#index'
  resource :dashboard, only: %i[index]
  resources :users, only: %i[index edit show update destroy]
  resources :boards, only: %i[index edit show update destroy]
  get 'login', to: 'user_sessions#new', as: :login
  post 'login', to: 'user_sessions#create'
  delete 'logout', to: 'user_sessions#destroy', as: :logout
end

  if Rails.env.development?
    mount LetterOpenerWeb::Engine, at: "/letter_opener"
  end
end
