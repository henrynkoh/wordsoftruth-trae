require "test_helper"

class RequestsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get requests_path
    assert_response :success
  end

  test "should get show" do
    get request_path(requests(:one))
    assert_response :success
  end

  test "should get new" do
    get new_request_path
    assert_response :success
  end

  test "should get create" do
    post requests_path, params: { request: { title: "Test", description: "Test desc", source_url: "http://example.com" } }
    assert_response :redirect
  end

  test "should get edit" do
    get edit_request_path(requests(:one))
    assert_response :success
  end

  test "should get update" do
    patch request_path(requests(:one)), params: { request: { title: "Updated" } }
    assert_response :redirect
  end
end
