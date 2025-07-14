class RequestsController < ApplicationController
  before_action :set_request, only: [:show, :edit, :update]
  before_action :authenticate_user!
  
  def index
    @requests = if current_user.admin?
                  Request.all.order(created_at: :desc)
                else
                  current_user.requests.order(created_at: :desc)
                end
  end

  def show
  end

  def new
    @request = Request.new
  end

  def create
    @request = current_user.requests.new(request_params)
    
    if @request.save
      redirect_to @request, notice: 'Request was successfully created.'
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @request.update(request_params)
      redirect_to @request, notice: 'Request was successfully updated.'
    else
      render :edit, status: :unprocessable_entity
    end
  end
  
  private
  
  def set_request
    @request = if current_user.admin?
                Request.find(params[:id])
              else
                current_user.requests.find(params[:id])
              end
  end
  
  def request_params
    params.require(:request).permit(:title, :description, :source_url, :status)
  end
  
  # Authentication methods are inherited from ApplicationController
end
