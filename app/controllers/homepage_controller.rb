class HomepageController < ApplicationController
  require "rqrcode"

  def index
    @user = Current.session.user
    @level = get_level(@user.exp)
    @exp_for_next_level = xp_for_level(@level+1) - xp_for_level(@level)
    @percent_to_next_level = percent_to_next_level
    tokens = @user.tokens + @user.offers.sum(:tokens)
    @carbon = (tokens * 0.2).round(2)
    @bottles_to_level_up = xp_for_level(@level+1) - @user.exp

    qr = RQRCode::QRCode.new("http://192.168.50.70:3000/recycling_sessions/new?user_id=#{@user.id}") 
    @svg = qr.as_svg(
      offset: 0,
      color: '000',
      shape_rendering: 'crispEdges',
      module_size: 6
    )
  end

end
