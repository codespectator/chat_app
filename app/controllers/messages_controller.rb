class MessagesController < ApplicationController
  before_action :require_login

  def index
    @messages = Message.includes(:user).order(:created_at)
    @message = current_user.messages.new
  end

  def create
    message = current_user.messages.build(message_params)
    if message.save
      ActionCable.server.broadcast "chat_channel", {
        email: message.user.email,
        initial: message.user.initial,
        content: message.content
      }
    end
    head :ok
  end

  private

  def message_params
    params.require(:message).permit(:content)
  end
end
