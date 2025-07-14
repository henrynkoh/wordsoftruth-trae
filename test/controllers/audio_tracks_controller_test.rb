require "test_helper"

class AudioTracksControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get audio_tracks_path
    assert_response :success
  end

  test "should get show" do
    get audio_track_path(audio_tracks(:one))
    assert_response :success
  end

  test "should get new" do
    get new_audio_track_path
    assert_response :success
  end

  test "should get create" do
    post audio_tracks_path, params: { audio_track: { title: "Test Track" } }
    assert_response :redirect
  end

  test "should get edit" do
    get edit_audio_track_path(audio_tracks(:one))
    assert_response :success
  end

  test "should get update" do
    patch audio_track_path(audio_tracks(:one)), params: { audio_track: { title: "Updated" } }
    assert_response :redirect
  end

  test "should get destroy" do
    delete audio_track_path(audio_tracks(:one))
    assert_response :redirect
  end
end
