require "test_helper"

class ChargerTypesControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get charger_types_index_url
    assert_response :success
  end

  test "should get show" do
    get charger_types_show_url
    assert_response :success
  end
end
