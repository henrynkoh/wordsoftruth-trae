require "test_helper"

class JobsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get jobs_path
    assert_response :success
  end

  test "should get show" do
    get job_path(jobs(:one))
    assert_response :success
  end
end
