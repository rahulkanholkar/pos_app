class CreateRefunds < ActiveRecord::Migration[8.0]
  def change
    create_table :refunds do |t|
      t.references :order, null: false, foreign_key: true
      t.references :order_items, null: false, foreign_key: true
      t.integer :amount_cents
      t.string :status
      t.text :reason

      t.timestamps
    end
  end
end
