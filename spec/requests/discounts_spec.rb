require 'rails_helper'

RSpec.describe "Discounts", type: :request do
  describe "GET /apply" do
    it "returns http success" do
      get "/discounts/apply"
      expect(response).to have_http_status(:success)
    end
  end

end
