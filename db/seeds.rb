# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

Customer.create!(email: 'alice@example.com', password: 'password', password_confirmation: 'password', admin: true)
5.times do |i|
  Product.create!(name: "Item #{i+1}", description: "Test product #{i+1}", price: (i+1) * 3.99, sku: "SKU#{i+1}", barcode: "BC#{1000+i}", stock: 50)
end

Discount.create!(code: "WELCOME10", percent: 10, active: true)
Discount.create!(code: "TENOFF", amount_cents: 1000, active: true)
