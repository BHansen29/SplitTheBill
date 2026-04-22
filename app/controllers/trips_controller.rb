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

  private def trip_params
    params.require(:trip).permit(:name, :description, :start_date, :end_date)
  end
end
