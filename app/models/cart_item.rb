class CartItem < ApplicationRecord
  belongs_to :cart
  belongs_to :product

  validates :quantity, numericality: { greater_than: 0 }

  before_validation :set_price

  def set_price
    self.price = product.price if price.blank? && product.present?
  end

  def line_total_cents
    (price * 100).to_i * quantity - (discount_cents || 0)
  end
end
