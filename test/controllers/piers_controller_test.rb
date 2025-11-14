require "test_helper"

class PiersControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get piers_index_url
    assert_response :success
  end
end
