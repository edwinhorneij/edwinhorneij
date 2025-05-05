module Admin
  class BaseController < ApplicationController
    layout "admin/application"

    before_action :authenticate_user!, :validate_admin_user

    def error_message(model)
      if model.errors.any?
        model.errors.full_messages.join(", ")
      else
        method_name = caller_locations.first.label
        "Error #{method_name.to_s.verb.conjugate(aspect: :progressive).sub(/^is /, '')} #{model.class.name.underscore.humanize.downcase}."
      end
    end

    private

    def validate_admin_user
      unless current_user.has_role? :administrator
        redirect_to root_path
      end
    end
  end
end
