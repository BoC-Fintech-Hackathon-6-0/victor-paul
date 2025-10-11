class UsersController < ApplicationController
  allow_unauthenticated_access only: %i[ new create ]
  rate_limit to: 10, within: 3.minutes, only: :create, with: -> { redirect_to new_session_url, alert: "Try again later." }

  def new
  end

  def create
    user = User.new(params.permit(:email_address, :password))

    if user.save
      start_new_session_for user
      redirect_to homepage_index_path, notice: "Sign Up Successfully."
    else
      redirect_to new_user_path, alert: "Sign Up Failed."
    end
  end
end
