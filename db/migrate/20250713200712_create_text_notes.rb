class CreateTextNotes < ActiveRecord::Migration[8.0]
  def change
    create_table :text_notes do |t|
      t.string :title
      t.text :content
      t.references :user, null: false, foreign_key: true
      t.string :status

      t.timestamps
    end
  end
end
