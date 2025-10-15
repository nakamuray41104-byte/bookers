Rails.application.routes.draw do
  root 'books#top'  # ルートパスをトップページに設定
  resources :books  # RESTfulなルーティング
end
