class ProfileController < ApplicationController
    def index
      @user = Current.session.user
      @past_exchanges = @user.user_offers.includes(:offer)
      @recycling_patterns = RecyclingEvent.all.group_by_month(:transaction_date, format: "%m/%Y").sum(:amount)
      @keys_array = @recycling_patterns.keys.map(&:to_json)
      @values_array = @recycling_patterns.values.map(&:to_json)
    end
end
