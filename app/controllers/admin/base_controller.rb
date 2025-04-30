module Admin
  class BaseController < ApplicationController

    # layout 'admin/application'

    before_action :authenticate_user!, :validate_admin_user

    private

    def validate_admin_user
      unless current_user.has_role? :administrator
        redirect_to root_path
      end
    end

  end
end
