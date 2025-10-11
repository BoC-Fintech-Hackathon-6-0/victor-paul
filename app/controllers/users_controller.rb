class UsersController < ApplicationController
  allow_unauthenticated_access only: %i[ new create add_tokens ]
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

  def add_tokens
    latest_session = RecyclingSession.order(created_at: :desc).first
    return unless latest_session # no session found

    amount = params[:amount].to_i

    RecyclingSession.transaction do
      user = latest_session.user
      user.tokens += amount
      user.exp += amount

      user.recycling_events.create(transaction_date: Date.today, amount: amount)

      user.save!

      latest_session.destroy!
    end

  end
end
