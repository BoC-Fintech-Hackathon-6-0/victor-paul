class CouponsController < ApplicationController
  def index
    @coupons = Current.session.user.coupons
  end
end
