class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern
  
  helper_method :current_user, :user_signed_in?
  
  protected
  
  def authenticate_user!
    redirect_to login_path, alert: 'Please log in to continue' unless user_signed_in?
  end
  
  def current_user
    @current_user ||= User.find_by(id: session[:user_id]) if session[:user_id]
  end
  
  def user_signed_in?
    !!current_user
  end
  
  def require_admin
    unless current_user&.admin?
      redirect_to root_path, alert: 'You are not authorized to perform this action'
    end
  end
end
