class RewardsController < ApplicationController
  def index
    user = Current.session.user
    @level = get_level(user.exp)
    @rewards = Reward.order(level: :desc)
  end
end
