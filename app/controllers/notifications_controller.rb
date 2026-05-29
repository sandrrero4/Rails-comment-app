class NotificationsController < ApplicationController
  def index
    @notifications = current_user
                       .notifications
                       .includes(:actor, comment: :user)
                       .recent
  end

  def mark_read
    notification = current_user.notifications.find(params[:id])
    notification.mark_read!
    redirect_back fallback_location: notifications_path
  end

  def mark_all_read
    current_user.notifications.unread.update_all(read_at: Time.current)
    redirect_to notifications_path, notice: t("notifications.mark.notice")
  end
end
