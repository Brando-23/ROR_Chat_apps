class Message < ApplicationRecord
  belongs_to :conversation
  belongs_to :sender, class_name: 'User'
  
  has_one_attached :image
  validates :content,presence: true
end
