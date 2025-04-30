json.extract! artwork, :id, :title, :creation_date, :notes, :created_at, :updated_at
json.url artwork_url(artwork, format: :json)
