require 'swagger_helper'

RSpec.describe 'Items API', type: :request do
  path '/items' do
    get 'Retrieves all items' do
      tags 'Items'
      produces 'application/json'

      response '200', 'items found' do
        schema type: :array,
          items: {
            type: :object,
            properties: {
              id: { type: :integer },
              name: { type: :string },
              description: { type: :string },
              price: { type: :number, format: :float },
              created_at: { type: :string, format: 'date-time' },
              updated_at: { type: :string, format: 'date-time' }
            },
            required: [ 'id', 'name', 'description', 'price' ]
          }

        let!(:items) { create_list(:item, 2) }
        run_test!
      end
    end

    post 'Creates an item' do
      tags 'Items'
      consumes 'application/json'
      parameter name: :item, in: :body, schema: {
        type: :object,
        properties: {
          name: { type: :string },
          description: { type: :string },
          price: { type: :number, format: :float }
        },
        required: [ 'name', 'description', 'price' ]
      }

      response '201', 'item created' do
        let(:item) { { name: 'Product A', description: 'Description of Product A', price: 99.99 } }
        run_test!
      end

      response '422', 'invalid request' do
        let(:item) { { name: '' } }
        run_test!
      end
    end
  end

  path '/items/{id}' do
    parameter name: :id, in: :path, type: :integer

    get 'Retrieves an item' do
      tags 'Items'
      produces 'application/json'

      response '200', 'item found' do
        schema type: :object,
          properties: {
            id: { type: :integer },
            name: { type: :string },
            description: { type: :string },
            price: { type: :number, format: :float },
            created_at: { type: :string, format: 'date-time' },
            updated_at: { type: :string, format: 'date-time' }
          },
          required: [ 'id', 'name', 'description', 'price' ]

        let(:id) { create(:item).id }
        run_test!
      end

      response '404', 'item not found' do
        let(:id) { 'invalid' }
        run_test!
      end
    end

    patch 'Updates an item' do
      tags 'Items'
      consumes 'application/json'
      parameter name: :item, in: :body, schema: {
        type: :object,
        properties: {
          name: { type: :string },
          description: { type: :string },
          price: { type: :number, format: :float }
        }
      }

      response '200', 'item updated' do
        let(:id) { create(:item).id }
        let(:item) { { price: 149.99 } }
        run_test!
      end

      response '404', 'item not found' do
        let(:id) { 'invalid' }
        let(:item) { { price: 149.99 } }
        run_test!
      end
    end

    delete 'Deletes an item' do
      tags 'Items'

      response '204', 'item deleted' do
        let(:id) { create(:item).id }
        run_test!
      end

      response '404', 'item not found' do
        let(:id) { 'invalid' }
        run_test!
      end
    end
  end
end
