class Order < ApplicationRecord
  belongs_to :customer
  has_many :order_items, dependent: :destroy
  has_many :refunds, dependent: :destroy

  enum status: { pending: 'pending', paid: 'paid', refunded: 'refunded', canceled: 'canceled' }

  def total_money
    Money.new(total_cents, "USD")
  end

  def self.sales_for_day(date)
    where(created_at: date.beginning_of_day..date.end_of_day, status: 'paid')
  end
end
