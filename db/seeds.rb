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

u1 = User.create(email_address: "1@1.1", password: "1", tokens: "342", exp: "100")

u1.cards.create!(card_type: "bus", number: "1550")
u1.cards.create!(card_type: "bike", number: "35125")

o1 = Offer.create(description: "1 month Bus", tokens: "400", exp_required: "0", category: "mobility")
o2 = Offer.create(description: "10 minutes bike", tokens: "15", exp_required: "0", category: "mobility")
o3 = Offer.create(description: "1 time parking", tokens: "7", exp_required: "0", category: "parking")
o4 = Offer.create(description: "1 month parking", tokens: "150", exp_required: "0", category: "parking")
o5 = Offer.create(description: "jinius", tokens: "200", exp_required: "0", category: "jinius")

u1.offers << o1
u1.offers << o2




