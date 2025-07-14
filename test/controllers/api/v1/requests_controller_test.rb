require "test_helper"

class Api::V1::RequestsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @admin = users(:admin)
    @viewer = users(:viewer)
    @request_one = requests(:one)
    @request_two = requests(:two)
  end

  test "should get index for admin" do
    get api_v1_requests_url, headers: { Authorization: "Bearer #{@admin.id}" }
    assert_response :success
    
    json_response = JSON.parse(response.body)
    assert_not_nil json_response["data"]
    assert_kind_of Array, json_response["data"]
  end
  
  test "should get index for viewer" do
    get api_v1_requests_url, headers: { Authorization: "Bearer #{@viewer.id}" }
    assert_response :success
    
    json_response = JSON.parse(response.body)
    assert_not_nil json_response["data"]
    assert_kind_of Array, json_response["data"]
  end
  
  test "should show request for admin" do
    get api_v1_request_url(@request_one), headers: { Authorization: "Bearer #{@admin.id}" }
    assert_response :success
    
    json_response = JSON.parse(response.body)
    assert_not_nil json_response["data"]
    assert_equal @request_one.id.to_s, json_response["data"]["id"]
  end
  
  test "should show request for owner" do
    get api_v1_request_url(@request_one), headers: { Authorization: "Bearer #{@viewer.id}" }
    assert_response :success
    
    json_response = JSON.parse(response.body)
    assert_not_nil json_response["data"]
    assert_equal @request_one.id.to_s, json_response["data"]["id"]
  end
  
  test "should not show request for non-owner" do
    # Assuming request_two belongs to admin, not viewer
    get api_v1_request_url(@request_two), headers: { Authorization: "Bearer #{@viewer.id}" }
    assert_response :not_found
  end
  
  test "should create request" do
    assert_difference('Request.count') do
      post api_v1_requests_url, 
           params: { 
             data: { 
               type: "requests", 
               attributes: { 
                 title: "New API Request", 
                 description: "Test description", 
                 sourceUrl: "https://example.com/test" 
               } 
             } 
           }, 
           headers: { 
             Authorization: "Bearer #{@viewer.id}", 
             CONTENT_TYPE: 'application/vnd.api+json', 
             ACCEPT: 'application/vnd.api+json' 
           }
    end

    assert_response :created
    
    json_response = JSON.parse(response.body)
    assert_not_nil json_response["data"]
    assert_equal "New API Request", json_response["data"]["attributes"]["title"]
  end
  
  test "should update request" do
    patch api_v1_request_url(@request_one), 
          params: { 
            data: { 
              type: "requests", 
              id: @request_one.id.to_s, 
              attributes: { 
                title: "Updated Title" 
              } 
            } 
          }, 
          headers: { 
            Authorization: "Bearer #{@admin.id}", 
            CONTENT_TYPE: 'application/vnd.api+json', 
            ACCEPT: 'application/vnd.api+json' 
          }
    assert_response :success
    
    json_response = JSON.parse(response.body)
    assert_not_nil json_response["data"]
    assert_equal "Updated Title", json_response["data"]["attributes"]["title"]
  end
  
  test "should not update request with invalid data" do
    patch api_v1_request_url(@request_one), 
          params: { 
            data: { 
              type: "requests", 
              id: @request_one.id.to_s, 
              attributes: { 
                title: "" # Invalid: title can't be blank
              } 
            } 
          }, 
          headers: { 
            Authorization: "Bearer #{@admin.id}", 
            CONTENT_TYPE: 'application/vnd.api+json', 
            ACCEPT: 'application/vnd.api+json' 
          }
    assert_response :unprocessable_entity
    
    json_response = JSON.parse(response.body)
    assert_not_nil json_response["errors"]
  end
  
  test "should reject unauthorized request" do
    get api_v1_requests_url
    assert_response :unauthorized
  end
end
