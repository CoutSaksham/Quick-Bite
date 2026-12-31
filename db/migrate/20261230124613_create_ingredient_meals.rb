class CreateIngredientMeals < ActiveRecord::Migration[8.1]
  def change
    create_table :ingredient_meals do |t|
      t.references :meal, null: false, foreign_key: true
      t.references :ingredient, null: false, foreign_key: true
      t.integer :quantity, default: 1, null: false

      t.timestamps
    end
  end
end
