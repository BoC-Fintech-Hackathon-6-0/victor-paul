class ClientController < ApplicationController
  allow_unauthenticated_access

  def index
    @amount = 25
  end

  def new
    @amount = params[:tokens]
  end

  def create
    amount = params[:tokens]
    if user = User.authenticate_by(params.permit(:email_address, :password))
      redirect_to edit_client_path(user, tokens: amount), notice: "Logged In Successfully."
    else
      redirect_to new_client_path, alert: "Sign In Failed. Try another email address or password."
    end
  end

  def edit
    @amount = params[:tokens]
  end
end
