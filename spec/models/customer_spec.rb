require 'rails_helper'

RSpec.describe Customer, type: :model do
  it "has many invoices" do
    customer = create(:customer)
    invoices = create_list(:invoice, 2, customer: customer)
    expect(customer.invoices.count).to eq(2)
  end

  context "validations" do
    it "requires the code to be unique" do
      customer = create(:customer, code: "CUS")
      another_customer = build(:customer, code: "CUS")
      expect(another_customer).not_to be_valid
    end

    it "requires the name to be present" do
      customer = build(:customer, name: "")
      expect(customer).to_not be_valid
    end
  end

end
