class RecyclingSessionsController < ApplicationController
  allow_unauthenticated_access only: %i[ index new ]

  def index
  end
  
  def new
    @recycling_session = RecyclingSession.create!(recycling_session_params)
    redirect_to recycling_sessions_path
  end

  private
  def recycling_session_params
    params.permit(:user_id)
  end

end
