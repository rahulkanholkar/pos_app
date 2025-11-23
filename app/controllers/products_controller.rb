class ProductsController < ApplicationController
  before_action :authenticate_customer!, only: [:index, :show]

  def index
    @products = Product.active.order(:name).page(params[:page]).per(24)
  end

  def show
    @product = Product.find(params[:id])
  end
end
