class ExpensesController < ApplicationController
  before_action :set_trip
  # Ensure user is logged in before accessing any expense actions
  before_action :authenticate_user!
  def new
    @expense = @trip.expenses.new
  end

  def create
      @expense = @trip.expenses.new(expense_params)
      if @expense.save
        redirect_to trip_path(@trip), notice: "Expense was successfully created."
      else
        # Flashes error message when user doesn't select correct options when creating a new expense.
        flash.now[:alert] = "Failed to create expense. Please check atleast one shared user and ensure the payer is included. Values must be greater than 0."
        render :new, status: :unprocessable_entity
      end
  end

  def show
    @expense = @trip.expenses.find(params[:id])
  end

  def destroy
    @expense = @trip.expenses.find(params[:id])
    @expense.destroy
    redirect_to trip_path(@trip), notice: "Expense was successfully deleted."
  end

  def edit
    @trip = Trip.find(params[:trip_id])
    @expense = @trip.expenses.find(params[:id])
  end

  def update
    @trip = Trip.find(params[:trip_id])
    @expense = @trip.expenses.find(params[:id])

    if @expense.update(expense_params)
      redirect_to trip_path(@trip), notice: "Expense was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private
  # Automatically sets the trip when working with expenses.
  def set_trip
    @trip = Trip.find(params[:trip_id])
  end
  def expense_params
    params.require(:expense).permit(:amount, :description, :user_id, :date, shared_user_ids: [])
  end
end
