class Artwork < ApplicationRecord
  include Discard::Model
  include Deactivatable

  has_many :artwork_images, inverse_of: :artwork, dependent: :destroy

  after_discard do
    artwork_images.discard_all
  end

  after_undiscard do
    artwork_images.undiscard_all
  end
end
