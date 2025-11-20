class CreatePodcasts < ActiveRecord::Migration[8.0]
  def change
    create_table :podcasts do |t|
      t.text :transcript
      t.text :timestamps
      t.float :duration

      t.timestamps
    end
  end
end
