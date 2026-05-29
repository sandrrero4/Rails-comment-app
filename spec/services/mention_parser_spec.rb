require "rails_helper"

RSpec.describe MentionParser do
  describe ".call" do
    it { expect(described_class.call("Hello @john")).to eq([ "john" ]) }
    it { expect(described_class.call("@john і @jane і @john")).to eq([ "john", "jane" ]) }
    it { expect(described_class.call("Just text")).to eq([]) }
    it { expect(described_class.call("@JOHN")).to eq([ "john" ]) }
  end
end
