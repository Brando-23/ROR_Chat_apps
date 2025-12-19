class ConversationsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_user 

  def create 
    @conversation = Conversation.find_by(sender: current_user, receiver: @user) ||Conversation.find_by(sender: @user, receiver: current_user)

    @conversation ||= Conversation.create(sender: current_user, receiver: @user)
    
    redirect_to user_conversation_messages_path(@user, @conversation)
  end

  private 

  def set_user
    @user = User.find(params[:user_id])
  end
end