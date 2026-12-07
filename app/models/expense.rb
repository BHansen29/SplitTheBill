class Expense < ApplicationRecord
  # Trip that the expense belongs to
  belongs_to :trip
  # User that paid for the expense
  belongs_to :user
  # People that owe money for the expense
  has_many :shared_expenses, dependent: :destroy
  has_many :shared_users, through: :shared_expenses, source: :user

  validate :shared_users_are_selected
  validates :amount, numericality: { greater_than: 0 }
  private
  # Method validiates expense creation selections.
  def shared_users_are_selected
    if shared_users.empty? || !shared_users.include?(user)
      errors.add(:shared_users)
    end
  end
end
