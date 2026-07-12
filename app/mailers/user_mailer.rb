class UserMailer < ApplicationMailer
  default from: "notifications@gamerstack.com"

  def welcome_email(user)
    @user = user
    mail(to: @user.email, subject: "Welcome to GamerStack!")
  end
end
