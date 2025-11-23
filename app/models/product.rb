class Product < ApplicationRecord
  validates :name, :price, presence: true
  scope :active, -> { where(active: true) }

  def price_cents
    (price * 100).to_i
  end
end
