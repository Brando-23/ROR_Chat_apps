class Conversation < ApplicationRecord
  belongs_to :sender, class_name: 'User'
  belongs_to :receiver, class_name: 'User'

  has_many :messages

   scope :between, ->(user1, user2) {where(sender_id: user1, receiver_id: user2).or(where(sender_id: user2, receiver_id: user1))}
end
