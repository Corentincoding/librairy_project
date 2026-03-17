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
          render json: { error: 'No items provided' }, status: :unprocessable_entity
          return
        end

        order = @current_user.orders.new(status: 'pending')

        ActiveRecord::Base.transaction do
          total_price = 0

          items.each do |item|
            book = Book.find(item[:book_id])
            quantity = item[:quantity].to_i
            if quantity <= 0
              raise ActiveRecord::Rollback, 'Quantity must be at least 1'
            end
            if book.stock < quantity
              render json: { error: "Stock insuffisant pour #{book.title}" }, status: :unprocessable_entity
              return
            end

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

        render json: { order: order.as_json(include: { order_items: { include: :book } }) }, status: :created
      rescue ActiveRecord::RecordNotFound
        render json: { error: 'Book not found' }, status: :not_found
      rescue ActiveRecord::RecordInvalid => e
        render json: { error: e.record.errors.full_messages.join(', ') }, status: :unprocessable_entity
      end
    end
  end
end
