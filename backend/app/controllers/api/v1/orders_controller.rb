module Api
  module V1
    class OrdersController < ApplicationController
      def index
        orders = @current_user.orders.includes(order_items: :book).order(created_at: :desc)
        render json: {
          orders: orders.as_json(include: { order_items: { include: :book } })
        }
      end

      def show
        order = @current_user.orders.includes(order_items: :book).find(params[:id])
        render json: { order: order.as_json(include: { order_items: { include: :book } }) }
      end

      def create
        items = params.require(:order).require(:items)

        if items.empty?
          return render json: { error: "No items provided" }, status: :unprocessable_entity
        end

        order = @current_user.orders.new(status: "pending")

        ActiveRecord::Base.transaction do
          total_price = 0

          items.each do |item|
            book = Book.find(item[:book_id])
            quantity = item[:quantity].to_i

            raise StandardError, "Quantity must be at least 1" if quantity <= 0
            raise StandardError, "Stock insuffisant pour #{book.title}" if book.stock < quantity

            unit_price = book.price.to_d
            total_price += unit_price * quantity

            order.order_items.build(
              book: book,
              quantity: quantity,
              unit_price: unit_price
            )

            book.update!(stock: book.stock - quantity)
          end

          order.total_price = total_price
          order.save!
        end

        session = StripeService::Client.instance.create_checkout_session(order)

        render json: {
          order: order,
          checkout_url: session.url,
        }, status: :created

      rescue ActiveRecord::RecordNotFound
        render json: { error: "Book not found" }, status: :not_found

      rescue StandardError => e
        render json: { error: e.message }, status: :unprocessable_entity
      end

      def cancel
        session = Stripe::Checkout::Session.retrieve(params[:session_id])
        order = Order.find_by(id: session.metadata.order_id)

        order&.cancel!

        render json: { success: true }
      end
    end


  end
end
