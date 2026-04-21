class TripController < ApplicationController
  # Ensure user is logged in before accessing any trip actions
  before_action :authenticate_user!
  def index
  end

  def new
  end

  def create
  end

  def show
  end
end
