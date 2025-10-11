class Card < ApplicationRecord
  belongs_to :user

  TYPES = ["bus", "bike", "scooter"].freeze

  validates :card_type, inclusion: { in: TYPES }
end
