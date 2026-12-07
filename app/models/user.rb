class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  # Trips that the user belongs to through groups
  has_many :trip_groups, dependent: :destroy
  has_many :trips, through: :trip_groups
  # Expenses that the user paid for
  has_many :expenses, dependent: :destroy
  # Expenses that the user owes money for
  has_many :shared_expenses, dependent: :destroy
  has_many :expenses_to_pay, through: :shared_expenses, source: :expense
end
