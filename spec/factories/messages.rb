FactoryBot.define do
  factory :message do
    content { "test" }

    trait :old do
      created_at { Time.now - 2.weeks }
      updated_at { Time.now - 2.weeks }
    end
  end
end
