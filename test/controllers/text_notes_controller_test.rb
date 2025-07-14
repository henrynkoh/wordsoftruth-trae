require "test_helper"

class TextNotesControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get text_notes_path
    assert_response :success
  end

  test "should get show" do
    get text_note_path(text_notes(:one))
    assert_response :success
  end

  test "should get new" do
    get new_text_note_path
    assert_response :success
  end

  test "should get create" do
    post text_notes_path, params: { text_note: { content: "Test note" } }
    assert_response :redirect
  end

  test "should get edit" do
    get edit_text_note_path(text_notes(:one))
    assert_response :success
  end

  test "should get update" do
    patch text_note_path(text_notes(:one)), params: { text_note: { content: "Updated note" } }
    assert_response :redirect
  end

  test "should get destroy" do
    delete text_note_path(text_notes(:one))
    assert_response :redirect
  end
end
