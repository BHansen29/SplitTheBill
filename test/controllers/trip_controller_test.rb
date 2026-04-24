require "test_helper"

class TripControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @user = users(:one)
    sign_in @user
  end

  test "should get index" do
    get trips_url
    assert_response :success
  end

  test "should get new" do
    get new_trip_url
    assert_response :success
  end

  test "should create trip" do
    assert_difference("Trip.count") do
      post trips_url, params: { trip: { name: "Test Trip", start_date: Date.today, end_date: Date.today + 7 } }
    end
    assert_redirected_to trips_path
  end

  test "should show trip" do
    get trip_url(trips(:one))
    assert_response :success
  end
end
