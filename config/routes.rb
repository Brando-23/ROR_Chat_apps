Rails.application.routes.draw do
  devise_for :users
  root to:"users#index"
  resources :users do 
    resources :conversations  do
      resources :messages
    end
  end
  
end
