class Bookmark < ApplicationRecord
  belongs_to :board
  belongs_to :user

  validates :user_id, uniqueness: { scope: :board_id }

  paginates_per 20
end
