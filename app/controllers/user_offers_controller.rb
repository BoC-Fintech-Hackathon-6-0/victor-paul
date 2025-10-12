class UserOffersController < ApplicationController

  def create
    @offer = Offer.find(params[:offer_id])
    @user = Current.session.user

    tokens = @offer.tokens
    redirect_path = offers_path

    if params[:tokens]
      redirect_path = success_path
      tokens = params[:tokens].to_i
    end

    if @user.tokens >= tokens
      @user_offer = @user.user_offers.new(offer: @offer, tokens: tokens)

      if @user_offer.save
        @user.tokens -= tokens
        @user.save!

        if @offer.category == "parking"
          @coupon = @user.coupons.create(description: @offer.description)
        end
 
        redirect_to redirect_path, notice: "Offer redeemed successfully!"
      else
        redirect_to redirect_path, alert: "Something went wrong"
      end
    else
      redirect_to redirect_path, notice: "Not enough tokens"
    end
  end

end
