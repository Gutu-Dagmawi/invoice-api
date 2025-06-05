FactoryBot.define do
  factory :item do
    name { Faker::Name }
    code { Faker::Word }
  end
end
