class Api::V1::RequestsController < Api::V1::BaseController
  before_action :set_request, only: [:show, :update]
  
  def index
    @requests = if @current_api_user.admin?
                  Request.all.order(created_at: :desc)
                else
                  @current_api_user.requests.order(created_at: :desc)
                end
    
    render json: @requests
  end

  def show
    render json: @request
  end

  def create
    @request = @current_api_user.requests.new(request_params)
    
    if @request.save
      render json: @request, status: :created
    else
      render json: { errors: @request.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    if @request.update(request_params)
      render json: @request
    else
      render json: { errors: @request.errors.full_messages }, status: :unprocessable_entity
    end
  end
  
  private
  
  def set_request
    @request = if @current_api_user.admin?
                Request.find(params[:id])
              else
                @current_api_user.requests.find(params[:id])
              end
  rescue ActiveRecord::RecordNotFound
    render json: { error: 'Request not found' }, status: :not_found
  end
  
  def request_params
    # For JSON API format, parameters are nested under data > attributes
    if params[:data] && params[:data][:attributes]
      # Convert camelCase keys to snake_case
      attributes = params[:data][:attributes].to_unsafe_h.transform_keys { |key| key.to_s.underscore }
      ActionController::Parameters.new(attributes).permit(:title, :description, :source_url, :status)
    else
      # Fallback for traditional format
      params.require(:request).permit(:title, :description, :source_url, :status)
    end
  end
  

end
