# frozen_string_literal: true

class Ability
  include CanCan::Ability

  def initialize(user)
    user ||=User.new 

    can :read,user

    can :create, Conversation 

    can :read, Conversation do |convo|
      convo.sender_id == user.id || convo.receiver_id == user.id
    end
  end
end
