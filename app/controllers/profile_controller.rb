class ProfileController < ApplicationController
    def index
      @user = Current.session.user
      @past_exchanges = @user.user_offers
    end
end
