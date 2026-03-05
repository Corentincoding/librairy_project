module AuthorizeAdmin
  extend ActiveSupport::Concern

  included do
    before_action :authorize_admin!
  end

  def authorize_admin!
    render json: { error: "Forbidden" }, status: :forbidden unless current_user&.admin?
  end
end
