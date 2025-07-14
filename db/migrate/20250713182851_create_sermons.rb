class CreateSermons < ActiveRecord::Migration[8.0]
  def change
    create_table :sermons do |t|
      t.string :title
      t.string :source_url
      t.text :content
      t.boolean :processed
      t.string :status

      t.timestamps
    end
  end
end
