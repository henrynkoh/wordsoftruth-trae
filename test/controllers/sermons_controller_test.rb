require "test_helper"

class SermonsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get sermons_path
    assert_response :success
  end

  test "should get show" do
    get sermon_path(sermons(:one))
    assert_response :success
  end

  test "should get new" do
    get new_sermon_path
    assert_response :success
  end

  test "should get create" do
    post sermons_path, params: { sermon: { title: "Test Sermon" } }
    assert_response :redirect
  end

  test "should get edit" do
    get edit_sermon_path(sermons(:one))
    assert_response :success
  end

  test "should get update" do
    patch sermon_path(sermons(:one)), params: { sermon: { title: "Updated" } }
    assert_response :redirect
  end

  test "should get destroy" do
    delete sermon_path(sermons(:one))
    assert_response :redirect
  end
end
