class Cart < ApplicationRecord
  belongs_to :customer, optional: true
  has_many :cart_items, dependent: :destroy

  enum status: { open: 'open', checked_out: 'checked_out' }

  def total_cents
    subtotal = cart_items.sum do |ci|
      (ci.price * 100).to_i * ci.quantity - ci.discount_cents.to_i
    end
    subtotal.to_i
  end

  def apply_discount_code(code)
    discount = Discount.active.find_by(code: code.upcase)
    return { error: 'Invalid discount' } unless discount
    # for demo, apply transaction-level amount or percent
    # store discount application in session or Cart model (simplified here)
    update!(applied_discount_code: discount.code) if respond_to?(:applied_discount_code)
    { success: true, discount: discount }
  end
end
