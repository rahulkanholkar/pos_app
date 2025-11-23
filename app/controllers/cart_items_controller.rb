class CartItemsController < ApplicationController
  before_action :set_cart

  def create
    product = Product.find(params[:product_id])
    item = @cart.cart_items.find_or_initialize_by(product: product)
    item.quantity += (params[:quantity] || 1).to_i
    item.price = product.price
    if item.save
      render json: { success: true, item: item, totals: totals_json }
    else
      render json: { success: false, errors: item.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    item = @cart.cart_items.find(params[:id])
    item.update(quantity: params[:quantity])
    render json: { success: true, item: item, totals: totals_json }
  end

  def destroy
    item = @cart.cart_items.find(params[:id])
    item.destroy
    render json: { success: true, totals: totals_json }
  end

  private

  def set_cart
    @cart = current_customer.cart
  end

  def totals_json
    subtotal_cents = @cart.cart_items.sum { |ci| (ci.price * 100).to_i * ci.quantity }
    { subtotal_cents: subtotal_cents }
  end
end
