module Admin
  class DashboardController < ApplicationController
    before_action :authenticate_admin!

    def index
      @total_sales_cents = Order.where(status: 'paid').sum(:total_cents)
      @transactions_count = Order.where(status: 'paid').count
      @top_products = Product.joins(:order_items)
                             .select('products.*, SUM(order_items.quantity) as sold_qty')
                             .group('products.id')
                             .order('sold_qty DESC')
                             .limit(10)
    end

    def sales_export
      date = params[:date] ? Date.parse(params[:date]) : Date.current
      orders = Order.sales_for_day(date)
      csv = CSV.generate(headers: true) do |csv|
        csv << ['Order ID', 'Customer', 'Total($)', 'Payment Method', 'Status', 'Created At']
        orders.each do |o|
          csv << [o.id, o.customer.email, o.total_cents.to_f / 100.0, o.payment_method, o.status, o.created_at]
        end
      end
      send_data csv, filename: "sales-#{date}.csv"
    end
  end
end
