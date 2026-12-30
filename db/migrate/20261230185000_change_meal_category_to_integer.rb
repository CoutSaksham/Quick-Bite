class ChangeMealCategoryToInteger < ActiveRecord::Migration[8.1]
  def up
    change_column_default :meals, :category, nil
    change_column :meals, :category, :integer,
      using: <<~SQL.squish,
        CASE category
          WHEN 'veg' THEN 0
          WHEN 'non_veg' THEN 1
          WHEN '0' THEN 0
          WHEN '1' THEN 1
          ELSE 0
        END
      SQL
      null: false
    change_column_default :meals, :category, 0
  end

  def down
    change_column_default :meals, :category, nil
    change_column :meals, :category, :string,
      using: <<~SQL.squish,
        CASE category
          WHEN 0 THEN '0'
          WHEN 1 THEN '1'
          ELSE '0'
        END
      SQL
      null: false
    change_column_default :meals, :category, "0"
  end
end
