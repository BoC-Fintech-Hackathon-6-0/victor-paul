class OffersController < ApplicationController

  def index
    @mobility = Offer.where(category: "mobility")
    @parking  = Offer.where(category: "parking")
    @user_tokens = Current.session.user.tokens
  end
  
end
