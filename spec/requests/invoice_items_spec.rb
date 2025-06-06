require 'rails_helper'

RSpec.describe "InvoiceItems", type: :request do
  describe "GET /index" do
    let(:invoice) { create(:invoice) }
    it "returns a list of invoice items" do
      get invoice_invoice_items_path(invoice.id)
      expect(response).to be_successful
      expect(response.content_type).to include("application/json")
      expect(JSON.parse(response.body).count).to eq(InvoiceItem.count)
    end
  end

  describe "POST /create" do
    let(:invoice) { create(:invoice) }
    let(:item) { create(:item) }

    it "creates a new invoice item" do
      post invoice_invoice_items_path(invoice.id), params: {
        invoice_item: {
          invoice_id: invoice.id,
          item_id: item.id,
          quantity: 2,
          price: 10.99
        }
      }
      expect(response).to be_created
      expect(InvoiceItem.count).to eq(1)
    end

    context "returns an error if the invoice item is not valid" do
      it "returns an error if required fields are missing" do
        post invoice_invoice_items_path(invoice.id), params: {
          invoice_item: {
            invoice_id: invoice.id,
            item_id: item.id
          }
        }
        expect(response).to have_http_status(:unprocessable_entity)
        expect(InvoiceItem.count).to eq(0)
      end
    end
  end

  describe "GET /show" do
    let(:invoice_item) { create(:invoice_item) }

    it "returns an invoice item" do
      get invoice_item_path(invoice_item.id)
      expect(response).to be_successful
      expect(response.content_type).to include("application/json")
      expect(JSON.parse(response.body)["id"]).to eq(invoice_item.id)
    end

    it "returns an error if the invoice item is not found" do
      get invoice_item_path(999)
      expect(response).to be_not_found
    end
  end

  describe "PATCH /update" do
    let(:invoice_item) { create(:invoice_item) }

    it "updates an invoice item" do
      patch invoice_item_path(invoice_item.id), params: {
        invoice_item: {
          quantity: 3,
          price: 15.99
        }
      }
      expect(response).to be_successful
      expect(invoice_item.reload.quantity).to eq(3)
      expect(invoice_item.reload.price).to eq(15.99)
    end

    it "returns an error if the invoice item is not found" do
      patch invoice_item_path(999), params: {
        invoice_item: {
          quantity: 3
        }
      }
      expect(response).to be_not_found
    end
  end

  describe "DELETE /destroy" do
    let!(:invoice_item) { create(:invoice_item) }

    it "deletes an invoice item" do
      expect {
        delete invoice_item_path(invoice_item.id)
      }.to change(InvoiceItem, :count).by(-1)
      expect(response).to be_successful
    end

    it "returns an error if the invoice item is not found" do
      delete invoice_item_path(999)
      expect(response).to be_not_found
    end
  end
end
