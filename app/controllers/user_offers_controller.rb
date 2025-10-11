class UserOffersController < ApplicationController

  def create
    @offer = Offer.find(params[:offer_id])
    @user = Current.session.user

    if @user.tokens >= @offer.tokens
      @user_offer = @user.user_offers.new(offer: @offer)

      if @user_offer.save
        @user.tokens -= @offer.tokens
        @user.save!

        if @offer.category == "parking"
          @coupon = @user.coupons.create(description: @offer.description)
        end
 
        redirect_to offers_path, notice: "Offer redeemed successfully!"
      else
        redirect_to offers_path, alert: "Something went wrong"
      end
    else
      redirect_to offers_path, notice: "Not enough tokens"
    end
  end

end
