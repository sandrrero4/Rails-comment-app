class ApplicationController < ActionController::Base
  before_action :authenticate_user!
  before_action :configure_permitted_parameters, if: :devise_controller?

  private

  def unread_notifications_count
    return 0 unless current_user
    current_user.notifications.unread.count
  end
  helper_method :unread_notifications_count

  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up,        keys: [ :username ])
    devise_parameter_sanitizer.permit(:account_update, keys: [ :username ])
  end
end
