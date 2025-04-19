class Task < ApplicationRecord
  belongs_to :user
  belongs_to :category

  validates :title, presence: true
  validates :details, presence: true
  validates :due_date, presence: true
  validate :due_date_is_not_in_the_past
  private

  def due_date_is_not_in_the_past
    if due_date.present? && due_date < Date.today
      errors.add(:due_date, "can't be in the past")
    end
  end
end
