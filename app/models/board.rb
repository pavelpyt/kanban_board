class Board < ApplicationRecord
  has_many :columns
  has_many :cards, through: :columns

  validates :name, presence: true
end
