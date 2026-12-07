class TripGroupsController < ApplicationController
  def accept
    @trip_group = TripGroup.find(params[:id])
    @trip_group.update(status: "accepted")
    redirect_to trips_path, notice: "You have joined the trip!"
  end

  def decline
    @trip_group = TripGroup.find(params[:id])
    @trip_group.destroy # Completely removes the invite
    redirect_to invites_trips_path, notice: "Invite declined."
  end
end
