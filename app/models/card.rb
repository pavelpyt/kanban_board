class Card < ApplicationRecord
  belongs_to :column
  validates :title, length: { maximum: 20, too_long: "%{count} characters is the maximum allowed" }
  validates :title, presence: true

  validates :task, length: { maximum: 150, too_long: "%{count} characters is the maximum allowed" }
  validates :task, presence: true

  validate :is_date_right

  validates :category, inclusion: { in: [ "backend", "frontend", "devops", "research" ], allow_nil: true }

  def color_class
    case category
    when "backend" then "border-purple-500 drop-shadow-lg drop-shadow-purple-500/50"
    when "frontend" then "border-pink-500 drop-shadow-lg drop-shadow-pink-500/50"
    when "devops" then "border-orange-500 drop-shadow-lg drop-shadow-orange-500/50"
    when "research" then "border-green-500 drop-shadow-lg drop-shadow-green-500/50"
    else "border-gray-500 drop-shadow-lg drop-shadow-gray-500/50"
    end
  end
  # Could have used return guard but like this it is more prettier
  def is_date_right
    if start_date.blank? || end_date.blank?
      nil # Using nil because return is redundant
    elsif start_date > end_date
      errors.add(:start_date, "The start date cannot be bigger than the end date")
    end
  end
end
