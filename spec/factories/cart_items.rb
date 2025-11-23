FactoryBot.define do
  factory :cart_item do
    cart { nil }
    product { nil }
    quantity { 1 }
    price { "9.99" }
    discount_cents { 1 }
  end
end
