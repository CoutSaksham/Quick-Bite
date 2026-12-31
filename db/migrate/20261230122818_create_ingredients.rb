class CreateIngredients < ActiveRecord::Migration[8.1]
  def change
    create_table :ingredients do |t|
      t.string :name, null: false
      t.decimal :price, precision: 10, scale: 2, null: false
      t.integer :category, default: 0, null: false
      t.integer :add_on_quantity, default: 0, null: false

      t.timestamps
    end
  end
end
