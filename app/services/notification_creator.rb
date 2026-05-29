class NotificationCreator
  def self.call(comment:)
    new(comment).run
  end

  def initialize(comment)
    @comment = comment
    @author = comment.user
  end

  def run
    usernames = MentionParser.call(@comment.body)
    return if usernames.empty?

    User.where(username: usernames)
      .where.not(id: @author.id)
      .find_each do |recipient|
      notification = Notification.find_or_initialize_by(
        recipient: recipient,
        comment: @comment
      )

      notification.actor ||= @author
      notification.save! if notification.new_record?
    end
  end
end
