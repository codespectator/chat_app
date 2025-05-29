# Preview all emails at http://localhost:3000/rails/mailers/user_email_digest_mailer_mailer
class UserEmailDigestMailerPreview < ActionMailer::Preview
  def weekly_digest
    UserEmailDigestMailer.weekly_digest(User.first.id)
  end
end
