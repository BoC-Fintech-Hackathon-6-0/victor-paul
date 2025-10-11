# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end


Session.delete_all
Card.delete_all
UserOffer.delete_all
User.delete_all
Offer.delete_all

u1 = User.create(email_address: "1@1.1", password: "1", tokens: "10000", exp: "100")

u1.cards.create!(card_type: "bus", number: "1550")
u1.cards.create!(card_type: "bike", number: "35125")

o1 = Offer.create(description: "Cool t-shirt", tokens: "50", exp_required: "10")
o2 = Offer.create(description: "Iphone 27 Pro Max Ultra Great", tokens: "3050", exp_required: "560")
o3 = Offer.create(description: "Willow Pillow", tokens: "15", exp_required: "35")
o4 = Offer.create(description: "Coffee Cup", tokens: "8", exp_required: "10")

u1.offers << o1
u1.offers << o4




