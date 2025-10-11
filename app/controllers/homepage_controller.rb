class HomepageController < ApplicationController
  require "rqrcode"

  def index
    @user = Current.session.user
    @level = get_level(@user.exp)

    tokens = @user.tokens + @user.offers.sum(:tokens)
    @carbon = tokens * 0.2

  end

  def qr_code
    qr = RQRCode::QRCode.new("https://google.com") 
    @svg = qr.as_svg(
      offset: 0,
      color: '000',
      shape_rendering: 'crispEdges',
      module_size: 6
    )
  end

  private
  def get_level(xp)
    level = ((-1 + Math.sqrt((8.0/5) * xp + 9)) / 2).floor
    return level
  end

end
