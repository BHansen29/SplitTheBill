require "test_helper"

class ExpensesControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @user = users(:one)
    @trip = trips(:one)
    sign_in @user
  end

  test "should get new" do
    get new_trip_expense_url(@trip)
    assert_response :success
  end

  test "should create expense" do
    assert_difference("Expense.count") do
      post trip_expenses_url(@trip), params: {
        expense: { description: "Dinner", amount: 20.00, date: Date.today, user_id: @user.id, shared_user_ids: [ @user.id ] }
      }
    end
    assert_redirected_to trip_path(@trip)
  end

  test "should show expense" do
    get trip_expense_url(@trip, expenses(:one))
    assert_response :success
  end

  test "should destroy expense" do
    assert_difference("Expense.count", -1) do
      delete trip_expense_url(@trip, expenses(:one))
    end
    assert_redirected_to trip_path(@trip)
  end
end
