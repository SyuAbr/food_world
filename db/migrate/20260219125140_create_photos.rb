class CreatePhotos < ActiveRecord::Migration[8.1]
  def change
    create_table :photos do |t|
      t.string :image_url
      t.references :imageable, polymorphic: true, null: false

      t.timestamps
    end
  end
end
