require 'rails_helper'

RSpec.describe "Customers API", type: :request do
  let(:customer) { create(:customer) }
  describe "GET /customers" do
    it "returns all customers" do
      create_list(:customer, 3)

      get '/customers'

      expect(response).to have_http_status(:ok)
      json = JSON.parse(response.body)

      expect(json.size).to eq(3)
    end

  end

  describe "GET /customers/:id" do
    let(:customer) { create(:customer) }

    it "returns the specific customer" do
      get "/customers/#{customer.id}"

      expect(response).to have_http_status(:ok)

      expect(response.parsed_body).to include(
                                        name: customer.name,
                                        code: customer.code
                                      )
    end

    describe "POST /customers" do
      post "/customers"

    end

    describe "UPDATE /customers/:id" do

    end

    describe "DELETE /customers/:id" do

    end
  end

end
