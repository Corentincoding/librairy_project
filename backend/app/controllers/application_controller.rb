class ApplicationController < ActionController::API
  include ActionController::Cookies
  before_action :authenticate_user!
  # méthode à utiliser pour protéger les controllers et routes
  rescue_from JWT::DecodeError, with: :unauthorized!
  rescue_from ActiveRecord::RecordNotFound, with: :unauthorized!

  def authenticate_user!
    header = request.headers["Authorization"]
    return unauthorized! unless header

    token = header.split(" ").last
    decoded = JwtService.decode(token)
    raise JWT::DecodeError unless decoded

    @current_user = User.find(decoded[:user_id])
  end

  def current_user
    @current_user
  end

  private

  def unauthorized!
    render json: { error: "Unauthorized" }, status: :unauthorized
  end
end
