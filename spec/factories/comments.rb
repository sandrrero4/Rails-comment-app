FactoryBot.define do
  factory :comment do
    association :user
    body { Faker::Lorem.sentence }
  end
end
