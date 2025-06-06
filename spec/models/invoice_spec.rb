require 'rails_helper'

RSpec.describe Invoice, type: :model do
  describe 'associations' do
    it 'belongs to a customer' do
      expect(Invoice.reflect_on_association(:customer).macro).to eq(:belongs_to)
    end

    it 'has many invoice items' do
      expect(Invoice.reflect_on_association(:invoice_items).macro).to eq(:has_many)
    end

    it 'has many items through invoice items' do
      expect(Invoice.reflect_on_association(:items).macro).to eq(:has_many)
      expect(Invoice.reflect_on_association(:items).options[:through]).to eq(:invoice_items)
    end
  end

  describe 'validations' do
    let(:invoice) { build(:invoice) }

    it 'is valid with valid attributes' do
      invoice = create(:invoice)
      expect(invoice).to be_valid
    end

    it 'is invalid without an invoice number' do
      invoice.invoice_number = nil
      expect(invoice).not_to be_valid
      expect(invoice.errors[:invoice_number]).to include("can't be blank")
    end

    it 'is invalid with a duplicate invoice number' do
      create(:invoice, invoice_number: 'INV-001')
      invoice.invoice_number = 'INV-001'
      expect(invoice).not_to be_valid
      expect(invoice.errors[:invoice_number]).to include('has already been taken')
    end

    it 'is invalid without a generated_on date' do
      invoice.generated_on = nil
      expect(invoice).not_to be_valid
      expect(invoice.errors[:generated_on]).to include("can't be blank")
    end

    it 'is invalid without a status' do
      invoice.status = nil
      expect(invoice).not_to be_valid
      expect(invoice.errors[:status]).to include("can't be blank")
    end

    it 'is invalid without a customer_id' do
      invoice.customer_id = nil
      expect(invoice).not_to be_valid
      expect(invoice.errors[:customer_id]).to include("can't be blank")
    end

    it 'is invalid without a total_price' do
      invoice.total_price = nil
      expect(invoice).not_to be_valid
      expect(invoice.errors[:total_price]).to include("can't be blank")
    end
  end

  describe 'status enum' do
    it 'defines the correct status values' do
      expect(Invoice.statuses).to eq({
        'pending' => 0,
        'in_progress' => 1,
        'completed' => 2
      })
    end

    it 'can be set to pending' do
      invoice = build(:invoice, status: :pending)
      expect(invoice.status).to eq('pending')
    end

    it 'can be set to in_progress' do
      invoice = build(:invoice, status: :in_progress)
      expect(invoice.status).to eq('in_progress')
    end

    it 'can be set to completed' do
      invoice = build(:invoice, status: :completed)
      expect(invoice.status).to eq('completed')
    end
  end
end
