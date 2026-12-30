class RootController < ApplicationController
  def index
    @current_user_email = current_user&.email
  end
end
