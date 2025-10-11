class User < ApplicationRecord
  has_secure_password
  has_many :sessions, dependent: :destroy

  has_many :user_offers
  has_many :offers, through: :user_offers

  has_many :cards
  has_many :coupons
  has_many :recycling_events

  has_many :user_rewards
  has_many :rewards, through: :user_rewards

  normalizes :email_address, with: ->(e) { e.strip.downcase }
end
