class AddPhotoCommentToPhotos < ActiveRecord::Migration[8.0]
  def change
    create_table :photo_comments do |t|
      t.text :body
      t.references :photo, null: false, foreign_key: true

      t.timestamps
    end
  end
end
