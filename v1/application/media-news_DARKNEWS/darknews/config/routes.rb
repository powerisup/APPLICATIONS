# config/routes.rb
Rails.application.routes.draw do
  resources :articles, only: [:index, :show]
  resources :feeds, only: [:index]
  
  root 'articles#index'
  
  require 'sidekiq/web'
  mount Sidekiq::Web => '/sidekiq'
end
