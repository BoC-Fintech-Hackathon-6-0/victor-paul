class ClientController < ApplicationController
  allow_unauthenticated_access

  def index
  end

  def new
  end

  def create
    if user = User.authenticate_by(params.permit(:email_address, :password))
      redirect_to edit_client_path(user), notice: "Logged In Successfully."
    else
      redirect_to new_client_path, alert: "Sign In Failed. Try another email address or password."
    end
  end

  def edit

  end
end
