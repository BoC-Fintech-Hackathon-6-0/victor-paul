class Card < ApplicationRecord
  belongs_to :user

  TYPES = ["Bus", "Bike", "Scooter"].freeze

  validates :card_type, inclusion: { in: TYPES }
end
