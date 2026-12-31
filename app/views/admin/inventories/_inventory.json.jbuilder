json.extract! inventory, :id, :store_id, :ingredient_id, :quantity, :created_at, :updated_at
json.url admin_inventory_url(inventory, format: :json)
