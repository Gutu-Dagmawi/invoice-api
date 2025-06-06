require 'swagger_helper'

RSpec.describe 'Customers API', type: :request do
  path '/customers' do
    get 'Retrieves all customers' do
      tags 'Customers'
      produces 'application/json'

      response '200', 'customers found' do
        schema type: :array,
          items: {
            type: :object,
            properties: {
              id: { type: :integer },
              name: { type: :string },
              email: { type: :string },
              phone: { type: :string },
              address: { type: :string },
              created_at: { type: :string, format: 'date-time' },
              updated_at: { type: :string, format: 'date-time' }
            },
            required: [ 'id', 'name', 'email', 'phone', 'address' ]
          }

        let!(:customers) { create_list(:customer, 2) }
        run_test!
      end
    end

    post 'Creates a customer' do
      tags 'Customers'
      consumes 'application/json'
      parameter name: :customer, in: :body, schema: {
        type: :object,
        properties: {
          name: { type: :string },
          email: { type: :string },
          phone: { type: :string },
          address: { type: :string }
        },
        required: [ 'name', 'email', 'phone', 'address' ]
      }

      response '201', 'customer created' do
        let(:customer) { { name: 'John Doe', email: 'john@example.com', phone: '1234567890', address: '123 Main St' } }
        run_test!
      end

      response '422', 'invalid request' do
        let(:customer) { { name: '' } }
        run_test!
      end
    end
  end

  path '/customers/{id}' do
    parameter name: :id, in: :path, type: :integer

    get 'Retrieves a customer' do
      tags 'Customers'
      produces 'application/json'

      response '200', 'customer found' do
        schema type: :object,
          properties: {
            id: { type: :integer },
            name: { type: :string },
            email: { type: :string },
            phone: { type: :string },
            address: { type: :string },
            created_at: { type: :string, format: 'date-time' },
            updated_at: { type: :string, format: 'date-time' }
          },
          required: [ 'id', 'name', 'email', 'phone', 'address' ]

        let(:id) { create(:customer).id }
        run_test!
      end

      response '404', 'customer not found' do
        let(:id) { 'invalid' }
        run_test!
      end
    end

    patch 'Updates a customer' do
      tags 'Customers'
      consumes 'application/json'
      parameter name: :customer, in: :body, schema: {
        type: :object,
        properties: {
          name: { type: :string },
          email: { type: :string },
          phone: { type: :string },
          address: { type: :string }
        }
      }

      response '200', 'customer updated' do
        let(:id) { create(:customer).id }
        let(:customer) { { name: 'Jane Doe' } }
        run_test!
      end

      response '404', 'customer not found' do
        let(:id) { 'invalid' }
        let(:customer) { { name: 'Jane Doe' } }
        run_test!
      end
    end

    delete 'Deletes a customer' do
      tags 'Customers'

      response '204', 'customer deleted' do
        let(:id) { create(:customer).id }
        run_test!
      end

      response '404', 'customer not found' do
        let(:id) { 'invalid' }
        run_test!
      end
    end
  end
end
