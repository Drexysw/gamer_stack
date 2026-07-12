class CreateReviews < ActiveRecord::Migration[8.1]
  def change
    create_table :reviews do |t|
      t.text :content
      t.integer :rating
      t.references :game, null: false, foreign_key: true
      t.string :user
      t.string :references

      t.timestamps
    end
  end
end
