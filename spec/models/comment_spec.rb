require "rails_helper"

RSpec.describe Comment, type: :model do
  it { is_expected.to belong_to(:user) }
  it { is_expected.to have_many(:notifications).dependent(:destroy) }
  it { is_expected.to validate_presence_of(:body) }

  describe "#owned_by?" do
    let(:user)    { create(:user) }
    let(:other)   { create(:user) }
    let(:comment) { create(:comment, user: user) }

    it { expect(comment.owned_by?(user)).to be true }
    it { expect(comment.owned_by?(other)).to be false }
    it { expect(comment.owned_by?(nil)).to be false }
  end
end
