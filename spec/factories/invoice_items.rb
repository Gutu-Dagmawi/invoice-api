FactoryBot.define do
  factory :invoice_item do
    association :invoice
    association :item
    quantity { Faker::Number.between(from: 1, to: 10) }
    price { Faker::Number.decimal(l_digits: 2, r_digits: 2) }
  end
end
