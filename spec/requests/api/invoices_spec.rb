require 'swagger_helper'

RSpec.describe 'Invoices API', type: :request do
  path '/invoices' do
    get 'Retrieves all invoices' do
      tags 'Invoices'
      produces 'application/json'

      response '200', 'invoices found' do
        schema type: :array,
          items: {
            type: :object,
            properties: {
              id: { type: :integer },
              invoice_number: { type: :string },
              generated_on: { type: :string, format: 'date' },
              status: { type: :string, enum: [ 'pending', 'in_progress', 'completed' ] },
              customer_id: { type: :integer },
              total_price: { type: :number, format: :float },
              created_at: { type: :string, format: 'date-time' },
              updated_at: { type: :string, format: 'date-time' }
            },
            required: [ 'id', 'invoice_number', 'generated_on', 'status', 'customer_id', 'total_price' ]
          }

        let!(:invoices) { create_list(:invoice, 2) }
        run_test!
      end
    end

    post 'Creates an invoice' do
      tags 'Invoices'
      consumes 'application/json'
      parameter name: :invoice, in: :body, schema: {
        type: :object,
        properties: {
          invoice_number: { type: :string },
          generated_on: { type: :string, format: 'date' },
          status: { type: :string, enum: [ 'pending', 'in_progress', 'completed' ] },
          customer_id: { type: :integer },
          total_price: { type: :number, format: :float }
        },
        required: [ 'invoice_number', 'generated_on', 'status', 'customer_id', 'total_price' ]
      }

      response '201', 'invoice created' do
        let(:customer) { create(:customer) }
        let(:invoice) { { invoice_number: 'INV-001', generated_on: Date.today, status: 'pending', customer_id: customer.id, total_price: 100.00 } }
        run_test!
      end

      response '422', 'invalid request' do
        let(:invoice) { { invoice_number: '' } }
        run_test!
      end
    end
  end

  path '/invoices/{id}' do
    parameter name: :id, in: :path, type: :integer

    get 'Retrieves an invoice' do
      tags 'Invoices'
      produces 'application/json'

      response '200', 'invoice found' do
        schema type: :object,
          properties: {
            id: { type: :integer },
            invoice_number: { type: :string },
            generated_on: { type: :string, format: 'date' },
            status: { type: :string, enum: [ 'pending', 'in_progress', 'completed' ] },
            customer_id: { type: :integer },
            total_price: { type: :number, format: :float },
            created_at: { type: :string, format: 'date-time' },
            updated_at: { type: :string, format: 'date-time' }
          },
          required: [ 'id', 'invoice_number', 'generated_on', 'status', 'customer_id', 'total_price' ]

        let(:id) { create(:invoice).id }
        run_test!
      end

      response '404', 'invoice not found' do
        let(:id) { 'invalid' }
        run_test!
      end
    end

    patch 'Updates an invoice' do
      tags 'Invoices'
      consumes 'application/json'
      parameter name: :invoice, in: :body, schema: {
        type: :object,
        properties: {
          invoice_number: { type: :string },
          generated_on: { type: :string, format: 'date' },
          status: { type: :string, enum: [ 'pending', 'in_progress', 'completed' ] },
          customer_id: { type: :integer },
          total_price: { type: :number, format: :float }
        }
      }

      response '200', 'invoice updated' do
        let(:id) { create(:invoice).id }
        let(:invoice) { { status: 'completed' } }
        run_test!
      end

      response '404', 'invoice not found' do
        let(:id) { 'invalid' }
        let(:invoice) { { status: 'completed' } }
        run_test!
      end
    end

    delete 'Deletes an invoice' do
      tags 'Invoices'

      response '204', 'invoice deleted' do
        let(:id) { create(:invoice).id }
        run_test!
      end

      response '404', 'invoice not found' do
        let(:id) { 'invalid' }
        run_test!
      end
    end
  end
end
