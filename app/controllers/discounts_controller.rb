class DiscountsController < ApplicationController
  before_action :authenticate_admin!

  def create
    @discount = Discount.new(discount_params)
    if @discount.save
      redirect_to admin_discounts_path, notice: 'Discount created'
    else
      render :new
    end
  end

  def apply

  end

  private

  def discount_params
    params.require(:discount).permit(:code, :amount_cents, :percent, :active, :usage_limit, :expires_at)
  end
end
