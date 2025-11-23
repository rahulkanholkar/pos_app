FactoryBot.define do
  factory :order do
    customer { nil }
    total_cents { 1 }
    status { "MyString" }
    payment_method { "MyString" }
    paid_at { "2025-11-23 18:08:38" }
  end
end
