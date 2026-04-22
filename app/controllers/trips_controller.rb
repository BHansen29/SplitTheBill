class TripsController < ApplicationController
  # Ensure user is logged in before accessing any trip actions
  before_action :authenticate_user!
  def index
    @trips = current_user.trips
  end

  def new
    @trip = Trip.new
  end

  def create
    @trip = Trip.new(trip_params)
    if @trip.save
      # Add the current user to the trip through the trip group
      TripGroup.create!(user: current_user, trip: @trip)
      redirect_to trips_path, notice: "Trip was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @trip = Trip.find(params[:id])
    # Ensure the current user is a member of the trip before showing details
    if !(current_user.trips.include?(@trip))
      redirect_to trips_path, alert: "You are not authorized to view this trip."
    end
  end

  private def trip_params
    params.require(:trip).permit(:name, :description, :start_date, :end_date)
  end
end
