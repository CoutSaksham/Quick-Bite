module Admin
  class BaseAdminController < ApplicationController
    before_action :authenticate_user!
    before_action :ensure_user_is_admin

    private

    def ensure_user_is_admin
      head :forbidden unless current_user.admin?
    end
  end
end
