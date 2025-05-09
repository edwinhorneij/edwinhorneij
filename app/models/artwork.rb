class Artwork < ApplicationRecord
  include Discard::Model
  include Deactivatable

  has_many :artwork_images, inverse_of: :artwork, dependent: :destroy
end
