require 'rails_helper'

RSpec.describe "Invoices", type: :request do
  let(:customer) { create(:customer) }
  describe "GET /index" do
    it "returns a list of invoices" do
      get invoices_path
      expect(response).to be_successful
      expect(response.content_type).to include("application/json")
      expect(JSON.parse(response.body).count).to eq(Invoice.count)
    end
  end

  describe "POST /create" do
    it "creates a new invoice" do
      post invoices_path, params: { invoice: { invoice_number: "123", generated_on: "2021-01-01", status: "pending", customer_id: customer.id, total_price: 100 } }
      expect(response).to be_created
      expect(Invoice.count).to eq(1)
    end

    context "returns an error if the invoice is not valid" do
      it "returns an error if the invoice's invoice_number is not valid" do
        post invoices_path, params: { invoice: { invoice_number: "", generated_on: "2021-01-01", status: "pending", customer_id: 1, total_price: 100 } }
        expect(response).to have_http_status(:unprocessable_entity)
        expect(Invoice.count).to eq(0)
      end

      it "returns an error if the invoice's generated_on is not valid" do
        post invoices_path, params: { invoice: { invoice_number: "123", generated_on: "", status: "pending", customer_id: 1, total_price: 100 } }
        expect(response).to have_http_status(:unprocessable_entity)
        expect(Invoice.count).to eq(0)
      end
      it "returns an error if the invoice's generated_on is in the future" do
        post invoices_path, params: { invoice: { invoice_number: "123", generated_on: "2097-01-01", status: "pending", customer_id: 1, total_price: 100 } }
        expect(response).to have_http_status(:unprocessable_entity)
        expect(Invoice.count).to eq(0)
      end

      it "returns an error if the invoice's status is not valid" do
        post invoices_path, params: { invoice: { invoice_number: "123", generated_on: "2021-01-01", status: "invalid", customer_id: 1, total_price: 100 } }
        expect(response).to have_http_status(:unprocessable_entity)
        expect(Invoice.count).to eq(0)
      end

      it "returns an error if the invoice's customer_id is not valid" do
        post invoices_path, params: { invoice: { invoice_number: "123", generated_on: "2021-01-01", status: "pending", customer_id: 999, total_price: 100 } }
        expect(response).to have_http_status(:unprocessable_entity)
        expect(Invoice.count).to eq(0)
      end

      it "returns an error if the invoice's total_price is not valid" do
        post invoices_path, params: { invoice: { invoice_number: "123", generated_on: "2021-01-01", status: "pending", customer_id: 1, total_price: "invalid" } }
        expect(response).to have_http_status(:unprocessable_entity)
        expect(Invoice.count).to eq(0)
      end

      it "returns an error if the invoice's invoice_number is not unique" do
        create(:invoice, invoice_number: "123")
        post invoices_path, params: { invoice: { invoice_number: "123", generated_on: "2021-01-01", status: "pending", customer_id: 1, total_price: 100 } }
        expect(response).to have_http_status(:unprocessable_entity)
        expect(Invoice.count).to eq(1)
      end

      it "returns an error if the invoice's customer_id is not found" do
        post invoices_path, params: { invoice: { invoice_number: "123", generated_on: "2021-01-01", status: "pending", customer_id: 999, total_price: 100 } }
        expect(response).to have_http_status(:unprocessable_entity)
        expect(Invoice.count).to eq(0)
      end
    end
  end

  describe "GET /show:id" do
    it "returns an invoice" do
      invoice = create(:invoice)
      get invoice_path(invoice.id)
      expect(response).to be_successful
      expect(response.content_type).to include("application/json")
      expect(JSON.parse(response.body)["id"]).to eq(invoice.id)
    end

    it "returns an error if the invoice is not found" do
      get invoice_path(999)
      expect(response).to be_not_found
    end
  end

  describe "PATCH /update:id" do
    it "updates an invoice" do
      invoice = create(:invoice)
      patch invoice_path(invoice.id), params: { invoice: { invoice_number: "123", generated_on: "2021-01-01", status: "pending", customer_id: 1, total_price: 100 } }
      expect(response).to be_successful
    end

    it "returns an error if the invoice is not found" do
      patch invoice_path(999), params: { invoice: { invoice_number: "123", generated_on: "2021-01-01", status: "pending", customer_id: 1, total_price: 100 } }
      expect(response).to be_not_found
    end
  end

  describe "DELETE /destroy:id" do
    it "deletes an invoice" do
      invoice = create(:invoice)
      delete invoice_path(invoice.id)
      expect(response).to be_successful
    end

    it "returns an error if the invoice is not found" do
      delete invoice_path(999)
      expect(response).to be_not_found
    end
  end
end
