class CreateRequests < ActiveRecord::Migration[8.0]
  def change
    create_table :requests do |t|
      t.string :title
      t.text :description
      t.string :source_url
      t.string :status
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
