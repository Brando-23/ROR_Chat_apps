class MessagesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_user
  before_action :set_conversation
  load_and_authorize_resource :conversation
  
  def index
    @messages = @conversation.messages.order(:created_at)
    @message = Message.new
  end

  def create
    @message = @conversation.messages.new(message_params)
    @message.sender = current_user
    if @message.save
      head :ok
    else 
      render :index
    end
      
  end

  private

  def set_user
    @user = User.find(params[:user_id])
  end

  def set_conversation
    @conversation =Conversation.between(current_user.id, @user.id).first ||Conversation.create(sender: current_user, receiver: @user)

  end

  def message_params
    params.require(:message).permit(:content, :image)
  end
end
