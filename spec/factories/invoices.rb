FactoryBot.define do
  FactoryBot.define do
    factory :invoice do
      invoice_number { Faker::Number.between(from: 1001, to: 10000) }
      generated_on { Faker::Date.backward(days: 30) }
      status { Faker::Number.between(from: 0, to: 2) }
      customer
      total_price { Faker::Number.decimal(l_digits: 3, r_digits: 2) }
    end
  end

end
