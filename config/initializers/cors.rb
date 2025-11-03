# config/initializers/cors.rb

Rails.application.config.middleware.insert_before 0, Rack::Cors do
  allow do
    # 'origins' kısmına Next.js sunucumuzun adresini (yani frontend'i) yazıyoruz
    origins "http://localhost:3001" 

    resource "*",
      headers: :any,
      methods: [:get, :post, :put, :patch, :delete, :options, :head]
  end
end