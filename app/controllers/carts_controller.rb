class CartsController < ApplicationController
  before_action :set_cart

  def show
    # show current cart
  end

  def update
    # update shipping addresses or similar
  end

  # AJAX endpoint for scanning barcode or manual code
  def scan
    code = params[:barcode].to_s.strip
    @product = Product.find_by(barcode: code) || Product.find_by(sku: code)
    if @product
      item = @cart.cart_items.find_or_initialize_by(product: @product)
      item.quantity += 1
      item.price = @product.price
      item.save!
      render json: { success: true, item: item_as_json(item), totals: totals_json }, status: :ok
    else
      render json: { error: 'Product not found' }, status: :not_found
    end
  end

  def apply_discount
    code = params[:code].to_s.strip.upcase
    discount = Discount.active.find_by(code: code)
    if discount
      # for simplicity store applied_discount in session
      session[:applied_discount] = discount.code
      render json: { success: true, discount: { code: discount.code, percent: discount.percent, amount_cents: discount.amount_cents }, totals: totals_json }
    else
      render json: { success: false, error: 'Invalid code' }, status: :unprocessable_entity
    end
  end

  private

  def set_cart
    @cart = current_customer.cart
  end

  def item_as_json(item)
    {
      id: item.id,
      product_name: item.product.name,
      quantity: item.quantity,
      price: item.price.to_f,
      line_total_cents: item.line_total_cents
    }
  end

  def totals_json
    subtotal_cents = @cart.cart_items.sum { |ci| (ci.price * 100).to_i * ci.quantity }
    discount = applied_discount_amount(subtotal_cents)
    tax_cents = (subtotal_cents - discount) * 0.1 # 10% tax for demo
    total_cents = subtotal_cents - discount + tax_cents
    { subtotal_cents: subtotal_cents, discount_cents: discount, tax_cents: tax_cents.to_i, total_cents: total_cents.to_i }
  end

  def applied_discount_amount(subtotal_cents)
    code = session[:applied_discount]
    return 0 unless code
    d = Discount.find_by(code: code)
    return 0 unless d
    if d.percent.present?
      (subtotal_cents * d.percent / 100.0).to_i
    else
      [d.amount_cents, subtotal_cents].min
    end
  end
end
