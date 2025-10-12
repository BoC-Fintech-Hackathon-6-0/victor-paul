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
Coupon.delete_all
RecyclingSession.delete_all
UserReward.delete_all
UserOffer.delete_all
RecyclingEvent.delete_all
User.delete_all
Offer.delete_all 
Reward.delete_all 

u1 = User.create(email_address: "1@1.1", password: "1", tokens: "342", exp: "280")

u1.cards.create!(card_type: "Bus", number: "1550121414213")
u1.cards.create!(card_type: "Bike", number: "351256543822")

o1 = Offer.create(description: "1 Month Free Buses", tokens: "400", exp_required: "0", category: "mobility")
o2 = Offer.create(description: "25 Minutes Bike", tokens: "15", exp_required: "0", category: "mobility")
o3 = Offer.create(description: "1 Time Parking", tokens: "7", exp_required: "0", category: "parking")
o4 = Offer.create(description: "1 Month Parking Free Municipal Parking", tokens: "150", exp_required: "0", category: "parking")
o5 = Offer.create(description: "jinius", tokens: "200", exp_required: "0", category: "jinius")
o6 = Offer.create(description: "wallet payment", tokens: "0", exp_required: "0", category: "wallet")


r1 = Reward.create!(description: "1 Free Coffee", level: "5")
r2 = Reward.create!(description: "4% Off Fuel", level: "10")
Reward.create!(description: "Buy 1 Get 1 FREE coffee", level: "15")
Reward.create!(description: "3 Days Free Bike Rides", level: "20")
Reward.create!(description: "1 Day Free Bus Rides", level: "25")

u1.coupons.create(description: "1 Free Coffee", expiration_date: Date.new(2025, 12, 25))
u1.coupons.create(description: "10% off fuel", expiration_date: Date.new(2026, 1, 13))

u1.recycling_events.create(transaction_date: Date.new(2025, 1, 25), amount: 30)
u1.recycling_events.create(transaction_date: Date.new(2025, 2, 25), amount: 50)
u1.recycling_events.create(transaction_date: Date.new(2025, 3, 25), amount: 44)
u1.recycling_events.create(transaction_date: Date.new(2025, 4, 25), amount: 52)
u1.recycling_events.create(transaction_date: Date.new(2025, 5, 25), amount: 49)
u1.recycling_events.create(transaction_date: Date.new(2025, 6, 25), amount: 60)
u1.recycling_events.create(transaction_date: Date.new(2025, 7, 25), amount: 62)
u1.recycling_events.create(transaction_date: Date.new(2025, 8, 25), amount: 57)
u1.recycling_events.create(transaction_date: Date.new(2025, 9, 25), amount: 46)

u1.user_offers.create!(offer: o1, tokens: o1.tokens)
u1.user_offers.create!(offer: o2, tokens: o2.tokens)

u1.rewards << r1
u1.rewards << r2



