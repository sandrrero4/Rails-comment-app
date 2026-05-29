require "rails_helper"

RSpec.describe User, type: :model do
  subject { build(:user) }

  it { is_expected.to have_many(:comments).dependent(:destroy) }
  it { is_expected.to have_many(:notifications).dependent(:destroy) }
  it { is_expected.to validate_presence_of(:username) }
  it { is_expected.to validate_uniqueness_of(:username).case_insensitive }
  it { is_expected.to validate_length_of(:username).is_at_least(2).is_at_most(30) }

  it "does not accepts username with special symbols" do
    expect(build(:user, username: "bad-name!")).not_to be_valid
  end
end
