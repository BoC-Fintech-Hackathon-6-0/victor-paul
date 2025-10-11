class Coupon < ApplicationRecord
  belongs_to :user

  before_create :generate_unique_code
  before_create :set_expiration_date
  
  private

  def generate_unique_code
    loop do
      self.code = SecureRandom.alphanumeric(10).upcase  # 10-character code, uppercase for readability
      break unless Coupon.exists?(code: code)           # ensure uniqueness
    end
  end

  def set_expiration_date
    self.expiration_date ||= 30.days.from_now
  end
  
end
