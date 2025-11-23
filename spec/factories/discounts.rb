FactoryBot.define do
  factory :discount do
    code { "MyString" }
    amount_cents { 1 }
    percent { 1 }
    active { false }
    usage_limit { 1 }
    expires_at { "2025-11-23 18:09:07" }
  end
end
