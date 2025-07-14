require "test_helper"

class ThemesControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get themes_path
    assert_response :success
  end

  test "should get show" do
    get theme_path(themes(:one))
    assert_response :success
  end

  test "should get new" do
    get new_theme_path
    assert_response :success
  end

  test "should get create" do
    post themes_path, params: { theme: { name: "Test Theme" } }
    assert_response :redirect
  end

  test "should get edit" do
    get edit_theme_path(themes(:one))
    assert_response :success
  end

  test "should get update" do
    patch theme_path(themes(:one)), params: { theme: { name: "Updated" } }
    assert_response :redirect
  end

  test "should get destroy" do
    delete theme_path(themes(:one))
    assert_response :redirect
  end
end
