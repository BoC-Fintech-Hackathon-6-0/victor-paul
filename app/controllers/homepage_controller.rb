class HomepageController < ApplicationController
  require "rqrcode"

  def index
    @user = Current.session.user
    @level = get_level

    tokens = @user.tokens + @user.offers.sum(:tokens)
    @carbon = tokens * 0.2

    qr = RQRCode::QRCode.new("http://198.192.50.70/recycling_sessions/new?user_id=#{@user.id}") 
    @svg = qr.as_svg(
      offset: 0,
      color: '000',
      shape_rendering: 'crispEdges',
      module_size: 6
    )
  end

  private
  def get_level
    ((-1 + Math.sqrt((8.0/5) * @user.exp + 9)) / 2).floor
  end

end
