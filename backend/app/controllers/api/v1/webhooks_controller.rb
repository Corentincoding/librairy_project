module Api
  module V1
    class WebhooksController < ApplicationController
      skip_before_action :authenticate_user!

      def stripe
        payload = request.body.read
        sig_header = request.env["HTTP_STRIPE_SIGNATURE"]
        endpoint_secret = ENV["STRIPE_WEBHOOK_SECRET"]

        event = ::Stripe::Webhook.construct_event(payload, sig_header, endpoint_secret)

        case event["type"]
          when "checkout.session.completed"
          session = event.data.object
          order = Order.find(session.metadata.order_id)

          order.mark_as_paid!

          when "checkout.session.expired"
            session = event.data.object
            order = Order.find_by(id: session.metadata.order_id)

            order&.cancel!
        end

        render json: { message: "success" }
      rescue => e
        render json: { error: e.message }, status: :bad_request
      end

      def cancel
        session_id = params[:session_id]

        session = Stripe::Checkout::Session.retrieve(session_id)
        order = Order.find_by(id: session.metadata.order_id)

        return head :not_found unless order

        if order.status == "pending"
          restore_stock(order)
          order.update!(status: "cancelled")
        end

        render json: { success: true, message: "paiement annulé avec succès" }
      end

      private

      def restore_stock(order)
        ActiveRecord::Base.transaction do
          order.order_items.each do |item|
            item.book.increment!(:stock, item.quantity)
          end
        end
      end
    end
  end
end
