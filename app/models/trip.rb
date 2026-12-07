class Trip < ApplicationRecord
  # Group that the trip belongs to
  has_many :trip_groups, dependent: :destroy
  has_many :users, through: :trip_groups
  # Expenses that belong to the trip
  has_many :expenses, dependent: :destroy

  validates :name, presence: true
  validates :start_date, presence: true
  validates :end_date, presence: true
end
