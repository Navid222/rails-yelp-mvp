# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

puts "Cleaning database..."
Review.destroy_all
Restaurant.destroy_all

puts "Creating restaurants..."

restaurants = [
  { name: "Sakura", address: "Hamburg", phone_number: "040123456", category: "japanese" },
  { name: "Bella Roma", address: "Berlin", phone_number: "030987654", category: "italian" },
  { name: "Le Coq", address: "Paris", phone_number: "010203040", category: "french" },
  { name: "Dragon Wok", address: "Munich", phone_number: "089111222", category: "chinese" },
  { name: "Bruxelles House", address: "Brussels", phone_number: "021234567", category: "belgian" }
]

restaurants.each { |attrs| Restaurant.create!(attrs) }

puts "Done!"
