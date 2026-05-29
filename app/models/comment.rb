class Comment < ApplicationRecord
  include MeiliSearch::Rails

  belongs_to :user
  has_many :notifications, dependent: :destroy

  validates :body, presence: true

  after_save :create_notifications

  meilisearch do
    attribute :body
    attribute :user_id
    attribute :username do
      user.username
    end
  end

  def owned_by?(candidate)
    user == candidate
  end

  def create_notifications
    NotificationCreator.call(comment: self)
  end
end
