class UserEmailDigestMailer < ApplicationMailer
  def weekly_digest(user_id)
    @user = User.find(user_id)

    mail(to: @user.email, subject: "Your weekly digest")
  end
end
