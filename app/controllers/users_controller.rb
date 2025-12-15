class UsersController < ApplicationController

  def index 
    if params[:search].present?
      @users = User.where('name LIKE ? OR email Like ?', "%#{params[:search]}%", "%#{params[:search]}%").paginate(page: params[:page], per_page: 5)

      msg_sent_count = 0
      msg_received_count = 0

      if params[:search].present?
        @usercount = @users.map do |user|
          conversation = Conversation.between(current_user.id, user.id).first

          if conversation.present?
            msg_sent_count = conversation.messages.where(sender_id: current_user.id).count
            msg_received_count = conversation.messages.where(sender_id: user.id).count
          end

          {
            user: user,
            msg_sent_count: msg_sent_count,
            msg_received_count: msg_received_count
          }   

        end
      end
    else
      @users = User.paginate(page: params[:page], per_page: 5)
    end              
  end

end
