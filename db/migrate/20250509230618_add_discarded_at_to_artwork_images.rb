class AddDiscardedAtToArtworkImages < ActiveRecord::Migration[8.0]
  def change
    add_column :artwork_images, :discarded_at, :datetime
    add_index :artwork_images, :discarded_at
  end
end
