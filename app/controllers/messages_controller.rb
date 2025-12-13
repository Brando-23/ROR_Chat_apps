class MessagesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_user
  before_action :set_conversation
  load_and_authorize_resource :conversation
  
  def index
    @messages = @conversation.messages.order(:created_at)
    @message = Message.new

    @receiver = @conversation.sender == current_user ? @conversation.receiver : @conversation.sender
  end

  def create
    @message = @conversation.messages.new(message_params)
    @message.sender = current_user

    if @message.save
      redirect_to user_conversation_messages_path(@user, @conversation), notice: "Message sent"
    else
      render :index
    end
  end

  private

  def set_user
    @user = User.find(params[:user_id])
  end

  def set_conversation
    @conversation = Conversation.find_by(id: params[:conversation_id]) ||Conversation.find_or_create_by(sender: current_user, receiver: @user)
  end

  def message_params
    params.require(:message).permit(:content, :image)
  end
end
