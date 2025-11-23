FactoryBot.define do
  factory :refund do
    order { nil }
    OrderItem { nil }
    amount_cents { 1 }
    status { "MyString" }
    reason { "MyText" }
  end
end
