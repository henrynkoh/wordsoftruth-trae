class CreateAudioTracks < ActiveRecord::Migration[8.0]
  def change
    create_table :audio_tracks do |t|
      t.string :title
      t.string :file_path
      t.integer :duration
      t.boolean :active

      t.timestamps
    end
  end
end
