class ArtworkImage < ApplicationRecord
  include Discard::Model
  include Deactivatable

  belongs_to :artwork, inverse_of: :artwork_images

  has_one_attached :image_file, dependent: :destroy
end
