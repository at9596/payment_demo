Rails.application.routes.draw do
  root "payment_intents#index"

  resources :payment_intents, only: [:create] do
    collection do
      post :webhook
    end
  end
end
