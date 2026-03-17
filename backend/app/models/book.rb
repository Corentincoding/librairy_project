class Book < ApplicationRecord
  validates :title, :author, :price, presence: true
  validates :price, numericality: { greater_than: 0 }
  validates :stock, numericality: { greater_than_or_equal_to: 0 }
  has_one_attached :cover_image

  scope :available, -> { where(available: true) }
  scope :in_stock, -> { where("stock > 0") }
  scope :by_category, ->(cat) { where(category: cat) if cat.present? }

  def available_for_sale?
    available && stock > 0
  end
end
