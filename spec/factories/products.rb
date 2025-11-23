FactoryBot.define do
  factory :product do
    name { "MyString" }
    description { "MyText" }
    price { "9.99" }
    sku { "MyString" }
    barcode { "MyString" }
    stock { 1 }
    active { false }
  end
end
