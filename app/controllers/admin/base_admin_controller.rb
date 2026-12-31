module Admin
  class BaseAdminController < ApplicationController
    before_action :authenticate_user!
    before_action :ensure_user_is_admin

    private def ensure_user_is_admin
      return if current_user.admin?
      redirect_to root_path, notice: "You do not have permission to access this page"
    end
  end
end
