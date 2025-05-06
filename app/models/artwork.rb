class Artwork < ApplicationRecord
  has_many :artwork_images, inverse_of: :artwork, dependent: :destroy
end
