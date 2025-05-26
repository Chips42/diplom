Rails.application.routes.draw do
  get "pages/about"
  get "pages/contact"
  # Главная страница — список стартапов
  root 'startups#index'

  # Статические страницы
  get "about", to: "pages#about"
  get "contact", to: "pages#contact"

  # PWA manifest
  get '/manifest.json', to: 'manifests#show', as: :pwa_manifest, defaults: { format: :json }

  # Стартапы и вложенные инвестиции
  resources :startups do
    resources :investments, only: [:create]
  end
end
