require 'swagger_helper'

RSpec.describe 'InvoiceItems API', type: :request do
  path '/invoices/{invoice_id}/invoice_items' do
    parameter name: :invoice_id, in: :path, type: :integer

    get 'Retrieves all invoice items for an invoice' do
      tags 'InvoiceItems'
      produces 'application/json'

      response '200', 'invoice items found' do
        schema type: :array,
          items: {
            type: :object,
            properties: {
              id: { type: :integer },
              invoice_id: { type: :integer },
              item_id: { type: :integer },
              quantity: { type: :integer },
              price: { type: :number, format: :float },
              created_at: { type: :string, format: 'date-time' },
              updated_at: { type: :string, format: 'date-time' }
            },
            required: [ 'id', 'invoice_id', 'item_id', 'quantity', 'price' ]
          }

        let(:invoice_id) { create(:invoice).id }
        let!(:invoice_items) { create_list(:invoice_item, 2, invoice_id: invoice_id) }
        run_test!
      end

      response '404', 'invoice not found' do
        let(:invoice_id) { 'invalid' }
        run_test!
      end
    end

    post 'Creates an invoice item' do
      tags 'InvoiceItems'
      consumes 'application/json'
      parameter name: :invoice_item, in: :body, schema: {
        type: :object,
        properties: {
          item_id: { type: :integer },
          quantity: { type: :integer },
          price: { type: :number, format: :float }
        },
        required: [ 'item_id', 'quantity', 'price' ]
      }

      response '201', 'invoice item created' do
        let(:invoice_id) { create(:invoice).id }
        let(:item) { create(:item) }
        let(:invoice_item) { { item_id: item.id, quantity: 2, price: 199.98 } }
        run_test!
      end

      response '422', 'invalid request' do
        let(:invoice_id) { create(:invoice).id }
        let(:invoice_item) { { quantity: 0 } }
        run_test!
      end

      response '404', 'invoice not found' do
        let(:invoice_id) { 'invalid' }
        let(:invoice_item) { { item_id: 1, quantity: 2, price: 199.98 } }
        run_test!
      end
    end
  end

  path '/invoice_items/{id}' do
    parameter name: :id, in: :path, type: :integer

    get 'Retrieves an invoice item' do
      tags 'InvoiceItems'
      produces 'application/json'

      response '200', 'invoice item found' do
        schema type: :object,
          properties: {
            id: { type: :integer },
            invoice_id: { type: :integer },
            item_id: { type: :integer },
            quantity: { type: :integer },
            price: { type: :number, format: :float },
            created_at: { type: :string, format: 'date-time' },
            updated_at: { type: :string, format: 'date-time' }
          },
          required: [ 'id', 'invoice_id', 'item_id', 'quantity', 'price' ]

        let(:id) { create(:invoice_item).id }
        run_test!
      end

      response '404', 'invoice item not found' do
        let(:id) { 'invalid' }
        run_test!
      end
    end

    patch 'Updates an invoice item' do
      tags 'InvoiceItems'
      consumes 'application/json'
      parameter name: :invoice_item, in: :body, schema: {
        type: :object,
        properties: {
          quantity: { type: :integer },
          price: { type: :number, format: :float }
        }
      }

      response '200', 'invoice item updated' do
        let(:id) { create(:invoice_item).id }
        let(:invoice_item) { { quantity: 3 } }
        run_test!
      end

      response '404', 'invoice item not found' do
        let(:id) { 'invalid' }
        let(:invoice_item) { { quantity: 3 } }
        run_test!
      end
    end

    delete 'Deletes an invoice item' do
      tags 'InvoiceItems'

      response '204', 'invoice item deleted' do
        let(:id) { create(:invoice_item).id }
        run_test!
      end

      response '404', 'invoice item not found' do
        let(:id) { 'invalid' }
        run_test!
      end
    end
  end
end
