class CreateThemes < ActiveRecord::Migration[8.0]
  def change
    create_table :themes do |t|
      t.string :name
      t.text :description
      t.string :background_color
      t.string :text_color
      t.string :font_family
      t.boolean :active

      t.timestamps
    end
  end
end
