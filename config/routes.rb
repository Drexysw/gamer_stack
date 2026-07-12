Rails.application.routes.draw do
  devise_for :users
  get "game_searches/index"
  resources :games do

    resources :reviews, only: [:create, :destroy]
  end

  get 'search', to: 'game_searches#index', as: 'game_search'
  get 'search/games/:api_id', to: 'game_searches#show', as: 'global_game'
  root 'games#index'
  get "up" => "rails/health#show", as: :rails_health_check

end
