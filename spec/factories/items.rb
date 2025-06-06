FactoryBot.define do
  factory :item do
    name { Faker::Name.name }
    code { Faker::Lorem.unique.word }
  end
end
