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
end
