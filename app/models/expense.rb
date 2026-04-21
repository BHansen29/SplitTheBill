class Expense < ApplicationRecord
  # Trip that the expense belongs to
  belongs_to :trip
  # User that paid for the expense
  belongs_to :user
  # People that owe money for the expense
  has_many :shared_expenses, dependent: :destroy
  has_many :shared_users, through: :shared_expenses, source: :user
end
