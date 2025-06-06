FactoryBot.define do
  factory :customer do
    name { Faker::Name.name }
    code { Faker::Lorem.unique.word }
  end
end
