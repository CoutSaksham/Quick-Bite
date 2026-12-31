json.extract! ingredient, :id, :name, :price, :category, :add_on_quantity, :created_at, :updated_at
json.url admin_ingredient_url(ingredient, format: :json)
