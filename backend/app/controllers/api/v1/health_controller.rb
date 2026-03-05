module Api
  module V1
    class HealthController < BaseController
      before_action :authenticate_user!
      def index
        puts "parametres reçus", params
        render json: {
          message: "Api is good"
        },
        status: :ok
      end
    end
  end
end
