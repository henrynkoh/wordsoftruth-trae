class CreateJobs < ActiveRecord::Migration[8.0]
  def change
    create_table :jobs do |t|
      t.string :job_type
      t.string :status
      t.integer :progress
      t.references :sermon, null: false, foreign_key: true
      t.references :video, null: false, foreign_key: true
      t.text :error_message

      t.timestamps
    end
  end
end
