Rails.application.routes.draw do
#resources :books, only: [:show, :index, :new, :create, :edit, :update, :destroy]
 root 'pages#home'
 #get 'main', to: 'pages#home'
 resources :books
end
