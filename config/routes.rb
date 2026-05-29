Rails.application.routes.draw do
  devise_for :users,
    controllers: {
      sessions:      "users/sessions",
      registrations: "users/registrations"
    }

  root "comments#index"

  resources :comments, only: %i[index create edit update destroy]

  resources :notifications, only: %i[index] do
    collection { patch :mark_all_read }
    member     { patch :mark_read    }
  end

  get "search", to: "searches#show", as: :search
end
