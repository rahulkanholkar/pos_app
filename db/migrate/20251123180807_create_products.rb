class CreateProducts < ActiveRecord::Migration[8.0]
  def change
    create_table :products do |t|
      t.string :name
      t.text :description
      t.decimal :price
      t.string :sku
      t.string :barcode
      t.integer :stock
      t.boolean :active

      t.timestamps
    end
  end
end
