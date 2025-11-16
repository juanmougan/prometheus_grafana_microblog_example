require "test_helper"

class HomeControllerTest < ActionDispatch::IntegrationTest
  test "should get metrics" do
    get home_metrics_url
    assert_response :success
  end
end
