class CreateGames < ActiveRecord::Migration[8.1]
  def change
    create_table :games do |t|
      t.string :title
      t.integer :api_id
      t.string :cover_url
      t.string :status, default: "Backlog"
      t.text :user_review

      t.timestamps
    end
  end
end
