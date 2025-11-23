require 'rails_helper'

RSpec.describe "Cart scanning", type: :request do
  let(:customer) { create(:customer) }
  let!(:product) { create(:product, barcode: "12345", price: 5.0) }

  before { sign_in customer }

  it 'adds product via scan' do
    post scan_cart_path, params: { barcode: '12345' }
    expect(response).to have_http_status(:ok)
    expect(customer.cart.cart_items.first.product).to eq(product)
  end
end
