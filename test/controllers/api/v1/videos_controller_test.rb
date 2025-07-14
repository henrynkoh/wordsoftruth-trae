require "test_helper"

class Api::V1::VideosControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get api_v1_videos_url
    assert_response :success
  end

  test "should get show" do
    get api_v1_video_url(videos(:one))
    assert_response :success
  end

  test "should get create" do
    post api_v1_videos_url, params: { video: { title: "Test Video" } }
    assert_response :success
  end

  test "should get update" do
    patch api_v1_video_url(videos(:one)), params: { video: { title: "Updated" } }
    assert_response :success
  end

  test "should get destroy" do
    delete api_v1_video_url(videos(:one))
    assert_response :success
  end
end
