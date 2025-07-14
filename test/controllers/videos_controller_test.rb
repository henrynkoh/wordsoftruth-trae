require "test_helper"

class VideosControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get videos_path
    assert_response :success
  end

  test "should get show" do
    get video_path(videos(:one))
    assert_response :success
  end

  test "should get new" do
    get new_video_path
    assert_response :success
  end

  test "should get create" do
    post videos_path, params: { video: { title: "Test Video" } }
    assert_response :redirect
  end

  test "should get edit" do
    get edit_video_path(videos(:one))
    assert_response :success
  end

  test "should get update" do
    patch video_path(videos(:one)), params: { video: { title: "Updated" } }
    assert_response :redirect
  end

  test "should get destroy" do
    delete video_path(videos(:one))
    assert_response :redirect
  end
end
