require "test_helper"

class Api::V1::JobsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get api_v1_jobs_url
    assert_response :success
  end

  test "should get show" do
    get api_v1_job_url(jobs(:one))
    assert_response :success
  end
end
