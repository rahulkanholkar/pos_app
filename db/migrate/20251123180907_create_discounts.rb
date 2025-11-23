class CreateDiscounts < ActiveRecord::Migration[8.0]
  def change
    create_table :discounts do |t|
      t.string :code
      t.integer :amount_cents
      t.integer :percent
      t.boolean :active
      t.integer :usage_limit
      t.datetime :expires_at

      t.timestamps
    end
  end
end
