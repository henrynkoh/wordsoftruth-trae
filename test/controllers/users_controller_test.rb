require "test_helper"

class UsersControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get users_path
    assert_response :success
  end

  test "should get show" do
    get user_path(users(:one))
    assert_response :success
  end

  test "should get new" do
    get new_user_path
    assert_response :success
  end

  test "should get create" do
    post users_path, params: { user: { email: "test@example.com", name: "Test", password: "password", role: "user" } }
    assert_response :redirect
  end

  test "should get edit" do
    get edit_user_path(users(:one))
    assert_response :success
  end

  test "should get update" do
    patch user_path(users(:one)), params: { user: { name: "Updated" } }
    assert_response :redirect
  end
end
