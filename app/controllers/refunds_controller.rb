class RefundsController < ApplicationController
  before_action :authenticate_customer!

  def create
    order = current_customer.orders.find(params[:order_id])
    oi = order.order_items.find(params[:order_item_id])
    refund = Refund.create!(order: order, order_item: oi, amount_cents: params[:amount_cents], status: 'requested', reason: params[:reason])
    render json: { success: true, refund_id: refund.id }
  rescue => e
    render json: { success: false, error: e.message }, status: :unprocessable_entity
  end
end
