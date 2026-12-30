json.extract! meal, :id, :name, :price, :category, :active, :created_at, :updated_at
json.url admin_meal_url(meal, format: :json)
