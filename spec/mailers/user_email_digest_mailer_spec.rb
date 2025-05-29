require "rails_helper"

RSpec.describe UserEmailDigestMailer, type: :mailer do
  describe "#weekly_digest" do
    subject(:mailer) { described_class.weekly_digest(user.id) }

    let(:user) { create(:user) }

    it "sends to the user" do
      expect(mailer.to).to include(user.email)
    end
  end
end
