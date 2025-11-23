require 'rails_helper'

RSpec.describe "Admin::Dashboards", type: :request do
  describe "GET /index" do
    it "returns http success" do
      get "/admin/dashboard/index"
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /sales_export" do
    it "returns http success" do
      get "/admin/dashboard/sales_export"
      expect(response).to have_http_status(:success)
    end
  end

end
