class MessagesController < ApplicationController
  before_action :authenticate_user!
  
  def index
    @receiver=User.find(params[:user_id])
    @messages=Message.where(sender_id:current_user.id,receiver_id:@receiver.id).or(Message.where(sender_id:@receiver.id,receiver_id:current_user.id)).order(:created_at) 
    @message=Message.new
  end

  def create 
    @message=Message.new(message_params)
    @message.sender_id=current_user.id

    if @message.save 
      redirect_to user_messages_path(user_id: @message.receiver_id),notice: "message sent"
    else  
      render :new
    end
  end

  private 
  
  def message_params
    params.require(:message).permit(:content, :receiver_id, :image)
  end


end
