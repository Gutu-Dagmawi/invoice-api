require 'rails_helper'

RSpec.describe "Items", type: :request do
  describe "GET /index" do
    it "returns a list of items" do
      get items_path
      expect(response).to be_successful
      expect(response.content_type).to include("application/json")
      expect(JSON.parse(response.body).count).to eq(Item.count)
    end
  end

  describe "POST /create" do
    it "creates a new item" do
      post items_path, params: { item: { code: "123", name: "Item 1" } }
      expect(response).to be_successful
      expect(Item.count).to eq(1)
    end

    context "returns an error if the item is not valid" do
      it "returns an error if the item's name is not valid" do
        post items_path, params: { item: { code: "123", name: "" } }
        expect(response).to have_http_status(:unprocessable_entity)
        expect(Item.count).to eq(0)
      end

     it "returns an error if the code is not unique" do
        create(:item, code: "123")
        post items_path, params: { item: { code: "123", name: "Item 1" } }
        expect(response).to have_http_status(:unprocessable_entity)
        expect(Item.count).to eq(1)
      end
    end
  end

  describe "GET /show:id" do
    it "returns an item" do
      item = create(:item)
      get item_path(item.id)
      expect(response).to be_successful
      expect(JSON.parse(response.body)["id"]).to eq(item.id)
    end

    it "returns an error if the item is not found" do
      get item_path(999)
      expect(response).to be_not_found
    end
  end

  describe "PATCH /update:id" do
    it "updates an item if the item is found and the params are valid" do
      item = create(:item)
      patch item_path(item.id), params: { item: { code: "123", name: "Item 1" } }
      expect(response).to be_successful
      expect(item.reload.code).to eq("123")
      expect(item.reload.name).to eq("Item 1")
    end

    it "returns an error if the item is not found" do
      patch item_path(999), params: { item: { code: "123", name: "Item 1" } }
      expect(response).to be_not_found
    end
  end

  describe "PUT /update:id" do
    it "updates an item" do
      item = create(:item)
      put item_path(item.id), params: { item: { code: "123", name: "Item 1" } }
      expect(response).to be_successful
      expect(item.reload.code).to eq("123")
      expect(item.reload.name).to eq("Item 1")
    end

    it "returns an error if the item is not found" do
      put item_path(999), params: { item: { code: "123", name: "Item 1" } }
      expect(response).to be_not_found
    end

    it "returns an error if the name is not valid" do
      item = create(:item)
      put item_path(item.id), params: { item: { code: "123", name: "" } }
      expect(response).to have_http_status(:unprocessable_entity)
    end

    it "returns an error if the code is not unique" do
      create(:item, code: "123")
      item = create(:item)
      put item_path(item.id), params: { item: { code: "123", name: "Item 1" } }
      expect(response).to have_http_status(:unprocessable_entity)
      expect(Item.count).to eq(2)
      expect(JSON.parse(response.body)["errors"]).to include("Code has already been taken")
    end
  end

  describe "DELETE /destroy" do
    it "deletes an item" do
      item = create(:item)
      delete item_path(item.id)
      expect(response).to be_successful
      expect(Item.count).to eq(0)
    end

    it "returns an error if the item is not found" do
      item = create(:item)
      delete item_path(999)
      expect(response).to be_not_found
      expect(Item.count).to eq(1)
    end
  end
end
