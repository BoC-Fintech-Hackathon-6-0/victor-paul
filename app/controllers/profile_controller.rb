class ProfileController < ApplicationController
    def index
      @user = Current.session.user
    end
end
