Rails.application.routes.draw do
  root "pages#home"
  get "/about", to: "pages#about"
  get "/contact", to: "pages#contact"

  resources :projects, only: [:index, :show]
  resources :services, only: [:index]

  # Contact form submission

  post "/contact_submit", to: "pages#contact_submit", as: :contact_submit
end
