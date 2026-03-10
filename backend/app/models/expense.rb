class Expense < ApplicationRecord
  belongs_to :category

   # Added!Prevent expenses from being created or updated with a future date
  validates :date, presence: true
  validate :date_cannot_be_in_the_future

  private

  def date_cannot_be_in_the_future
    # Added! Only validate if date is present to avoid duplicate error messages
    if date.present? && date > Date.today
      errors.add(:date, "cannot be in the future")
    end
  end
end
