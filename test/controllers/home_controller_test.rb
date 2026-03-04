require "test_helper"

class HomeControllerTest < ActionDispatch::IntegrationTest
  test "should redirect unauthenticated user" do
    get home_url
    assert_response :redirect
  end

  test "should get index when signed in" do
    sign_in users(:one)
    get home_url
    assert_response :success
  end
end
