class ScheduleEmailDigestJob < ApplicationJob
  queue_as :default

  def perform
    User.all.each do |u|
      UserEmailDigestMailer.weekly_digest(u.id).deliver_later
    end
  end
end
