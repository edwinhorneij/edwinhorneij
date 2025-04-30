class CreateArtworks < ActiveRecord::Migration[8.0]
  def change
    create_table :artworks do |t|
      t.string :title
      t.string :creation_date
      t.text :notes

      t.timestamps
    end
  end
end
