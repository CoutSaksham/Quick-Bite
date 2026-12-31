json.extract! store, :id, :name, :opening_time, :closing_time, :created_at, :updated_at
json.url admin_store_url(store, format: :json)
