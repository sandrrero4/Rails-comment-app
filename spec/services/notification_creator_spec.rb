require "rails_helper"

RSpec.describe NotificationCreator do
  let(:author) { create(:user, username: "author") }
  let!(:mentioned) { create(:user, username: "ivan") }

  describe ".call" do
    it "creates a notification for a mentioned user" do
      comment = create(:comment, user: author, body: "Hello @ivan")
      notification = Notification.find_by(recipient: mentioned, comment: comment)

      expect(notification).not_to be_nil
    end

    it "does not create a notification for the author themselves" do
      comment = create(:comment, user: author, body: "Hello @author")

      expect(
          Notification.find_by(recipient: author, comment: comment)
      ).to be_nil
    end

    it "does not fail when there are no mentions" do
      comment = create(:comment, user: author, body: "Just text")
      Notification.delete_all

      expect {
        described_class.call(comment: comment)
      }.not_to raise_error
    end
  end
end
