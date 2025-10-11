class Offer < ApplicationRecord
  has_many :user_offers
  has_many :users, through: :user_offers
end
