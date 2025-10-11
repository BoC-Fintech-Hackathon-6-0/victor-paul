class RewardsController < ApplicationController
  def index
    user = Current.sessions.user
    @level = get_level(user.exp)
    @rewards = Reward.all
  end
end
