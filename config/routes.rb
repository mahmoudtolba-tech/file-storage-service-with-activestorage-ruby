Rails.application.routes.draw do
  # Health check
  get "/health", to: proc { [200, {}, ["OK"]] }

  # ActiveStorage routes for direct uploads (optional)
  # mount ActionCable.server => '/cable'

  namespace :api do
    namespace :v1 do
      resources :file_records, only: [:index, :show, :create] do
        member do
          get :download
        end
      end
    end
  end
end