module ApiAuthentication
  extend ActiveSupport::Concern
  
  included do
    skip_before_action :verify_authenticity_token
    before_action :authenticate_api_request
  end
  
  private
  
  def authenticate_api_request
    # This is a simple token-based authentication
    # In a real application, you would use a more secure method like JWT
    api_token = request.headers['Authorization']&.split(' ')&.last
    
    if api_token.present?
      @current_api_user = User.find_by(id: api_token) # Using user ID as token for simplicity
    end
    
    unless @current_api_user
      render json: { 
        errors: [
          {
            status: '401',
            title: 'Unauthorized',
            detail: 'You are not authorized to access this resource'
          }
        ]
      }, status: :unauthorized
    end
  end
  
  def current_api_user
    @current_api_user
  end
end