require 'rails_helper'

RSpec.describe Customer, type: :model do
  describe 'associations' do
    it 'has many invoices' do
      assoc = Customer.reflect_on_association(:invoices)
      expect(assoc.macro).to eq(:has_many)
    end
  end

  describe 'validations' do
    it 'requires the code to be unique' do
      customer = create(:customer, code: "CUS")
      another_customer = build(:customer, code: "CUS")
      expect(another_customer).not_to be_valid
      expect(another_customer.errors[:code]).to include('has already been taken')
    end

    it 'requires the name to be present' do
      customer = build(:customer, name: "")
      expect(customer).not_to be_valid
      expect(customer.errors[:name]).to include("can't be blank")
    end

    it 'requires the code to be present' do
      customer = build(:customer, code: "")
      expect(customer).not_to be_valid
      expect(customer.errors[:code]).to include("can't be blank")
    end
  end
end
