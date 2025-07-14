require "test_helper"

class Api::V1::SermonsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get api_v1_sermons_url
    assert_response :success
  end

  test "should get show" do
    get api_v1_sermon_url(sermons(:one))
    assert_response :success
  end

  test "should get create" do
    post api_v1_sermons_url, params: { sermon: { title: "Test Sermon" } }
    assert_response :success
  end

  test "should get update" do
    patch api_v1_sermon_url(sermons(:one)), params: { sermon: { title: "Updated" } }
    assert_response :success
  end

  test "should get destroy" do
    delete api_v1_sermon_url(sermons(:one))
    assert_response :success
  end
end
