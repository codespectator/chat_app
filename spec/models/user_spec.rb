require "rails_helper"

RSpec.describe User, type: :model do
  context "validations" do
    it { is_expected.to validate_presence_of(:email) }
    it { is_expected.to validate_uniqueness_of(:email) }
    it { is_expected.to validate_presence_of(:password) }
    it { is_expected.to validate_confirmation_of(:password) }
  end

  describe "#initial" do
    subject(:user) { create :user, email: "john@doe.com" }

    it "returns first letter of email address" do
      expect(user.initial).to eq("j")
    end
  end
end
