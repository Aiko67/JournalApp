Rails.application.routes.draw do
  root "categories#index"

  get "/signup", to: "users#new"
  post "/users", to: "users#create"

  get "/login", to: "sessions#new"
  post "/login", to: "sessions#create"
  delete "/logout", to: "sessions#destroy", as: :logout

  resources :users do
    resources :categories do
      resources :tasks, only: [:index, :new, :create, :show, :edit, :update, :destroy]
    end
    # Add this to define user_tasks_path
    resources :tasks, only: [:index]  # <-- This line
  end
end
