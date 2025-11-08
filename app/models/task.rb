class Task < ApplicationRecord
  belongs_to :user

  def days_remaining
      return nil unless due_date.present?
      (due_date - Date.today).to_i
  end
end
