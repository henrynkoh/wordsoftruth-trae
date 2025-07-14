class Api::V1::BaseController < ApplicationController
  include ApiAuthentication
  
  # Set JSON API content type for all responses
  before_action :set_json_api_content_type
  
  # Common API error handling
  rescue_from ActiveRecord::RecordNotFound, with: :not_found
  rescue_from ActionController::ParameterMissing, with: :bad_request
  rescue_from ActiveRecord::RecordInvalid, with: :unprocessable_entity
  
  private
  
  def not_found
    render json: { errors: [{ status: '404', title: 'Not Found', detail: 'Resource not found' }] }, status: :not_found
  end
  
  def bad_request
    render json: { errors: [{ status: '400', title: 'Bad Request', detail: 'Bad request' }] }, status: :bad_request
  end
  
  def unprocessable_entity(exception)
    errors = exception.record.errors.map do |field, message|
      {
        status: '422',
        title: 'Validation Error',
        detail: "#{field.to_s.humanize} #{message}",
        source: { pointer: "/data/attributes/#{field.to_s.camelize(:lower)}" }
      }
    end
    
    render json: { errors: errors }, status: :unprocessable_entity
  end
  
  private
  
  def set_json_api_content_type
    response.headers['Content-Type'] = 'application/vnd.api+json'
  end
end