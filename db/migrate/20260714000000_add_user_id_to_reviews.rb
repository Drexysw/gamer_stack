class AddUserIdToReviews < ActiveRecord::Migration[8.1]
  def change
    add_reference :reviews, :user, null: true, foreign_key: true
    remove_column :reviews, :user, :string
  end
end
