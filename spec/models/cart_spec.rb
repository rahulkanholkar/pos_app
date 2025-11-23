require 'rails_helper'

RSpec.describe Cart, type: :model do
  let(:customer) { create(:customer) }
  let(:cart) { create(:cart, customer: customer) }
  let(:product) { create(:product, price: 10.00) }

  it 'calculates total cents' do
    cart.cart_items.create!(product: product, quantity: 2, price: product.price)
    expect(cart.total_cents).to eq(2000)
  end
end
