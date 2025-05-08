module Deactivatable
  extend ActiveSupport::Concern
  included do
    def deactivate
      discard
    end

    def reactivate
      undiscard
    end
  end
end
