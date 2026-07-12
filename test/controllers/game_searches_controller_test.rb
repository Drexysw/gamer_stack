require "test_helper"

class GameSearchesControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get game_searches_index_url
    assert_response :success
  end
end
