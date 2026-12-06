class CreateEventComments < ActiveRecord::Migration[8.0]
  def change
    create_table :event_comments do |t|
      t.text :body
      t.references :event, null: false, foreign_key: true

      t.timestamps
    end
  end
end
