Rails.application.routes.draw do
  root "top#main"
  get "top/login_form" => "top#login_form"   
  post "top/login" => "top#login"
  get "top/logout" => "top#logout"
  
  resources :users
  resources :tweets
  resources :likes
  resources :likes, only: [:create, :destroy]

end
