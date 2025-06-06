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
  end

  describe "POST /customers" do
    let(:create_params) {
      {
        name: Faker::Name.name,
        code: Faker::Lorem.unique.word
      }
    }

    it "results in a successful customer creation if made with valid body" do
      expect {
        post "/customers", params: create_params.to_json, headers: { "CONTENT_TYPE" => "application/json",
                                                                     "ACCEPT" => "application/json" } }.to change(Customer, :count).by(1)

      expect(response).to have_http_status(:created)
      expect(JSON.parse(response.body).deep_symbolize_keys).to include(create_params)
    end
  end

  describe "PATCH /customers/:id" do
    # let!(:customer) { Customer.create(name: "Original Name", code: "original_code") }

    let(:update_params) {
      {
        customer: {
          name: "Updated Name",
          code: "updated code"
        }
      }
    }

    it "updates an existing customer's name when given valid data" do
      expect {
        patch "/customers/#{customer.id}",
              params: update_params.to_json,
              headers: { "Content-Type" => "application/json" }
      }.to change { customer.reload.name }.from(customer[:name]).to("Updated Name")

      expect(response).to have_http_status(:ok)
    end
  end

  describe "DELETE /customers/:id" do
    let!(:customer) { create(:customer) }

    it "deletes a specific customer if found" do
      expect {
        delete "/customers/#{customer.id}"
      }.to change { Customer.count }.by(-1)

      expect(response).to have_http_status(:no_content)
      expect(response.body).to be_empty
    end
  end
end


