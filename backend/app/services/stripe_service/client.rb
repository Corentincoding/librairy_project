module StripeService
  class Client
    def self.instance
      @instance ||= new
    end

    def initialize
      ::Stripe.api_key = ENV["STRIPE_SECRET_KEY"]
    end

    def create_checkout_session(order)
      ::Stripe::Checkout::Session.create(
        payment_method_types: [ "card" ],
        line_items: build_line_items(order),
        mode: "payment",
        success_url: "#{ENV['FRONT_URL']}/success?session_id={CHECKOUT_SESSION_ID}",
        cancel_url: "http://localhost:5173/cancel?session_id={CHECKOUT_SESSION_ID}",
        metadata: {
          order_id: order.id
        }
      )
    end

    private

    def build_line_items(order)
      order.order_items.map do |item|
        {
          price_data: {
            currency: "eur",
            product_data: {
              name: item.book.title
            },
            unit_amount: (item.unit_price * 100).to_i
          },
          quantity: item.quantity
        }
      end
    end
  end
end
