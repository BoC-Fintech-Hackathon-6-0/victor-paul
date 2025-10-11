class OffersController < ApplicationController

  def index
    @mobility = Offer.where(category: "mobility")
    @parking  = Offer.where(category: "parking")
    @tokens = Current.session.user.tokens
  end
  
end
