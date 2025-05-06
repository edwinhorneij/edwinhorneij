class CreateArtworkImages < ActiveRecord::Migration[8.0]
  def change
    create_table :artwork_images do |t|
      t.belongs_to :artwork, null: false, foreign_key: true

      t.timestamps
    end
  end
end
