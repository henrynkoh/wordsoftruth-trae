class CreateVideos < ActiveRecord::Migration[8.0]
  def change
    create_table :videos do |t|
      t.string :title
      t.text :description
      t.references :sermon, null: false, foreign_key: true
      t.string :status
      t.string :youtube_id
      t.integer :view_count

      t.timestamps
    end
  end
end
