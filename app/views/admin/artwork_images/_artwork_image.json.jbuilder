json.extract! artwork_image, :id, :artwork_id, :created_at, :updated_at
json.url artwork_image_url(artwork_image, format: :json)
