module Api
  module V1
    class CartController < ApplicationController
      def show
        cart = current_cart
        render json: serialize_cart(cart)
      end

      def add_item
        cart = current_cart
        book = Book.find(params.require(:book_id))

        item = cart.order_items.find_by(book_id: book.id)

        if item
          item.update!(quantity: item.quantity + 1)
        else
          cart.order_items.create!(book: book, quantity: 1, unit_price: book.price)
        end

        render json: serialize_cart(cart)
      end

      def update_item
        cart = current_cart
        item = cart.order_items.find(params[:id])
        item.update!(quantity: params.require(:quantity).to_i)
        render json: serialize_cart(cart)
      end

      def remove_item
        cart = current_cart
        item = cart.order_items.find(params[:id])
        item.destroy!
        render json: serialize_cart(cart)
      end

      private

      def current_cart
        puts current_user()
        current_user.orders.find_or_create_by(status: :cart)
      end

      def serialize_cart(cart)
        {
          id: cart.id,
          status: cart.status,
          items: cart.order_items.includes(:book).map do |item|
            {
              id: item.id,
              quantity: item.quantity,
              unit_price: item.unit_price.to_f,
              book: item.book.as_json(only: [:id, :title, :author, :price, :description, :category, :stock, :available], methods: [] )
            }
          end
        }
      end
    end
  end
end
