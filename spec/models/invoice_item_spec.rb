require 'rails_helper'

RSpec.describe InvoiceItem, type: :model do
  describe 'associations' do
    it 'belongs to an item' do
      assoc = InvoiceItem.reflect_on_association(:item)
      expect(assoc.macro).to eq(:belongs_to)
    end

    it 'belongs to an invoice' do
      assoc = InvoiceItem.reflect_on_association(:invoice)
      expect(assoc.macro).to eq(:belongs_to)
    end
  end

  describe 'validations' do
    let(:invoice_item) { build(:invoice_item) }

    it 'is valid with valid attributes' do
      invoice_item = create(:invoice_item)
      expect(invoice_item).to be_valid
    end

    it 'is invalid without an item_id' do
      invoice_item.item_id = nil
      expect(invoice_item).not_to be_valid
      expect(invoice_item.errors[:item_id]).to include("can't be blank")
    end

    it 'is invalid without an invoice_id' do
      invoice_item.invoice_id = nil
      expect(invoice_item).not_to be_valid
      expect(invoice_item.errors[:invoice_id]).to include("can't be blank")
    end

    it 'is invalid without a quantity' do
      invoice_item.quantity = nil
      expect(invoice_item).not_to be_valid
      expect(invoice_item.errors[:quantity]).to include("can't be blank")
    end

    it 'is invalid without a price' do
      invoice_item.price = nil
      expect(invoice_item).not_to be_valid
      expect(invoice_item.errors[:price]).to include("can't be blank")
    end
  end
end
