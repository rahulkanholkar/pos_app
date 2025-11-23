class OrdersController < ApplicationController
  before_action :authenticate_customer!
  before_action :set_cart, only: [:new, :create]

  def new
    @order = Order.new
    @cart_items = @cart.cart_items
  end

  def create
    # simulate AJAX payment processing: expect payment params via AJAX
    ActiveRecord::Base.transaction do
      @order = current_customer.orders.create!(status: 'pending', payment_method: params[:payment_method])
      subtotal_cents = @cart.cart_items.sum { |ci| (ci.price * 100).to_i * ci.quantity }
      discount_cents = applied_discount_amount(subtotal_cents)
      tax_cents = ((subtotal_cents - discount_cents) * 0.1).to_i # 10% tax
      total_cents = subtotal_cents - discount_cents + tax_cents
      @order.update!(total_cents: total_cents)

      @cart.cart_items.each do |ci|
        @order.order_items.create!(
          product: ci.product,
          quantity: ci.quantity,
          price_cents: (ci.price * 100).to_i,
          discount_cents: ci.discount_cents || 0
        )
      end

      # simulate payment gateway: if payment_method == 'card' and amount > 0, pretend to charge
      # If success:
      @order.update!(status: 'paid', paid_at: Time.current)
      @cart.update!(status: 'checked_out')
      # create a new cart for customer
      Cart.create!(customer: current_customer)
    end

    render json: { success: true, order_id: @order.id }, status: :ok
  rescue => e
    render json: { success: false, error: e.message }, status: :unprocessable_entity
  end

  def show
    @order = current_customer.orders.find(params[:id])
  end

  private

  def set_cart
    @cart = current_customer.cart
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
