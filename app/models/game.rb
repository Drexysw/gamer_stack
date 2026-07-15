class Game < ApplicationRecord
  belongs_to :user
  has_many :reviews, dependent: :destroy

  validates :api_id, uniqueness: { scope: :user_id, message: "is already in your backlog" }
  validates :title, presence: true
end
