require "rails_helper"

RSpec.describe Message, type: :model do
  describe "validations" do
    it { is_expected.to validate_presence_of(:content) }
  end

  describe "#count_from_monday" do
    let(:user) { create(:user) }

    before do
      2.times { create(:message, :old, user:) }
      3.times { create(:message, user:) }
    end

    it "returns 3 messages" do
      expect(described_class.count_from_monday).to eq(3)
    end
  end

  describe "#count_since_last_message_for" do
    let(:subject_user) { create(:user) }
    let(:other_user) { create(:user) }

    before do
      2.times { create(:message, user: subject_user) }
      3.times { create(:message, user: other_user) }
    end

    it "returns 3 messages" do
      expect(described_class.count_since_last_message_for(subject_user.id)).to eq(3)
    end
  end
end
