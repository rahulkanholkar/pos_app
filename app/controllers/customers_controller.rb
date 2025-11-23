# app/controllers/customers_controller.rb
class CustomersController < ApplicationController
  before_action :authenticate_customer!
  before_action :set_customer, only: [:show, :edit, :update]

  # GET /profile
  def show
    @orders = @customer.orders.order(created_at: :desc)
  end

  # GET /profile/edit
  def edit
  end

  # PATCH /profile
  def update
    if @customer.update(customer_params)
      redirect_to profile_path, notice: "Profile updated successfully."
    else
      flash.now[:alert] = "Could not update profile."
      render :edit
    end
  end

  private

  def set_customer
    @customer = current_customer
  end

  def customer_params
    params.require(:customer).permit( :email, :first_name, :last_name )
  end
end
