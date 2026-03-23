class Order < ApplicationRecord
  belongs_to :user
  has_many :order_items, dependent: :destroy
  has_many :books, through: :order_items

  validates :status, presence: true

  enum :status, {
    cart: 0,
    pending: 1,
    paid: 2,
    abandoned: 3
  }

  def restore_stock!
    return unless pending?

    ActiveRecord::Base.transaction do
      order_items.each do |item|
        item.book.increment!(:stock, item.quantity)
      end
    end
  end

  def mark_as_paid!
    return if paid?

    update!(status: "paid")
  end

  def cancel!
    return unless pending?

    restore_stock!
    update!(status: "abandoned")
  end
end
