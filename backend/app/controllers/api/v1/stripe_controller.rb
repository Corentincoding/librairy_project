module Api
  module V1
    class StripeController < ApplicationController
      skip_before_action :authenticate_user!

      def show_session
        stripe_session = ::Stripe::Checkout::Session.retrieve(params[:id])

        render json: {
          status: stripe_session.payment_status,   # "paid", "unpaid", "no_payment_required"
          email: stripe_session.customer_details&.email,
          amount_total: stripe_session.amount_total,
          currency: stripe_session.currency,
          order_id: stripe_session.metadata&.order_id
        }
      rescue => e
        render json: { error: e.message }, status: :bad_request
      end
    end
  end
end
