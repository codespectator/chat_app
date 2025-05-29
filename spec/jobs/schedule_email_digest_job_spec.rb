require "ostruct"
require "rails_helper"

RSpec.describe ScheduleEmailDigestJob do
  let(:user) { create(:user) }
  let(:mock_mailer) { OpenStruct.new(deliver_later: true) }

  it "schedule an individual email per user" do
    expect(UserEmailDigestMailer).to receive(:weekly_digest).with(user.id).and_return(mock_mailer)
    described_class.perform_now
  end
end
