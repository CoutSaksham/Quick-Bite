class AddSlugAndIsDefaultToStores < ActiveRecord::Migration[8.1]
  def change
    add_column :stores, :slug, :string, null: false
    add_column :stores, :is_default, :boolean, default: false, null: false
  end
end
