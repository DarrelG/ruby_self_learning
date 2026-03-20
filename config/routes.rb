Rails.application.routes.draw do

  #Authentication routes
  get "/login", to: "view#login"
  get "/signup", to: "view#signup"
  post "/signup", to: "user#create" 
  post "/login", to: "user#login"
  get "/logout", to: "view#logout"
  resources :user

  #Transaction routes
  post "/addBalance", to: "transaction#add_balance"
  post "/addExpense", to: "transaction#add_expense"
  resources :transaction

  #Root route
  root "view#home"
  get '/(:param)(/:month)', to: "view#home"

end
