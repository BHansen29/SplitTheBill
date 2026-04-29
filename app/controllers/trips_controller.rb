class TripsController < ApplicationController
  # Ensure user is logged in before accessing any trip actions
  before_action :authenticate_user!
  def index
    @trips = current_user.trips.where(trip_groups: { status: "accepted" })
  end

  def new
    @trip = Trip.new
  end

  def create
    @trip = Trip.new(trip_params)
    if @trip.save
      # Add the current user to the trip through the trip group
      TripGroup.create!(user: current_user, trip: @trip, status: "accepted")
      redirect_to trips_path, notice: "Trip was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @trip = Trip.find(params[:id])
    @memberships = @trip.trip_groups.includes(:user)
    # Ensure the current user is a member of the trip before showing details
    if !(current_user.trips.include?(@trip))
      redirect_to trips_path, alert: "You are not authorized to view this trip."
    end

    # Collects data for the Chart.js visual.
    @spending_data = @trip.users.map do |user|
      total_spent = @trip.expenses.where(user: user).sum(:amount)
      { user: user, total_spent: total_spent }
    end
  end

  def invites
    @pending_invites = TripGroup.where(user: current_user, status: "pending")
  end

  def remove_member
    @trip = Trip.find(params[:id])
    trip_group = TripGroup.find_by(user: current_user, trip: @trip)
    if trip_group
      trip_group.destroy
      redirect_to trips_path, notice: "You have left the trip."
    else
      redirect_to trips_path, alert: "You are not a member of this trip."
    end
  end

  def add_member
    @trip = Trip.find(params[:id])
    user = User.find_by(email: params[:email])
    if user
      existing_group = TripGroup.find_by(user: user, trip: @trip)
      if existing_group
        redirect_to @trip, alert: "User is already a member of the trip."
      else
        TripGroup.create!(user: user, trip: @trip, status: "pending")
        redirect_to @trip, notice: "Invitation sent to #{user.email}."
      end
    else
      redirect_to @trip, alert: "No user found with that email."
    end
  end

  def invite
    @trip = Trip.find(params[:id])
  end

  # Expense settlement logic
  def settle_up
    @trip = Trip.find(params[:id])
    @members = @trip.users

    # Creates a hash table for each user and their balance.
    balances = Hash.new(0)
    @trip.expenses.each do |expense|
      # Gives the user who paid for each expense the amount they paid.
      balances[expense.user_id] += expense.amount

      share = expense.amount / (expense.shared_users.count)
      expense.shared_users.each do |user|
        # Subtracts the share of the expense from each user that shared it.
        balances[user.id] -= share
      end
    end

    # Sorts users in the group into two categories, either they are owed money or they owe money to other members
    payer = balances.select { |user_id, balance| balance > 0 }
    borrower = balances.select { |user_id, balance| balance < 0 }

    @settlements = []
    # Matches payers with borrowers
    payer.each do |payer_id, amount_owed|
      borrower.each do |borrower_id, amount_owing|
        next if amount_owed <= 0 || amount_owing >= 0

        # Finds the cheaper option between the two, either the payer gets fully paid back or the borrower pays off their debt, and creates a settlement for that amount.
        settlement_amount = [ amount_owed, amount_owing.abs ].min
        @settlements << { payer: User.find(payer_id), borrower: User.find(borrower_id), amount: settlement_amount }

        balances[payer_id] -= settlement_amount
        balances[borrower_id] += settlement_amount
      end
    end
  end
  private def trip_params
    params.require(:trip).permit(:name, :description, :start_date, :end_date)
  end
end
