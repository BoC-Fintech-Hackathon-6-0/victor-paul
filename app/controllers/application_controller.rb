class ApplicationController < ActionController::Base
  include Authentication
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  def get_level(exp)
    ((-1 + Math.sqrt((8.0/5) * exp + 9)) / 2).floor
  end

  def xp_for_level(level)
    (5.0 / 8) * ((2 * level + 1) ** 2 - 9) + 5
  end

  def percent_to_next_level
    ((@user.exp - xp_for_level(@level))/@exp_for_next_level*100).to_i
  end
end
