json.extract! location, :id, :name, :opening_time, :closing_time, :created_at, :updated_at
json.url admin_location_url(location, format: :json)
