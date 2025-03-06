Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      post '/signup', to: 'users#create'
      post '/login', to: 'sessions#create'
    
      get '/products' => 'products#index'
      get '/products/:id' => 'products#show'
      post '/products' => 'products#create'
      patch '/products/:id' => 'products#update'
      delete '/products/:id' => 'products#destroy'
    
      patch '/users' => 'users#change_role'
    end
  end
end
