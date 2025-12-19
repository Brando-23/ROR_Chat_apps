class Message < ApplicationRecord
  belongs_to :conversation
  belongs_to :sender, class_name: 'User'
  
  has_one_attached :image
  validates :content,presence: true

  after_create_commit :broadcast_message

  private 
  def broadcast_message
    MessageChannel.broadcast_to(
      conversation,
      {
        id: id,
        content: content,
        sender_id: sender_id,
        sender_name: sender.name,
        created_at: created_at.strftime("%d %b %Y, %I:%M %p"),

        image_url: image.attached? ? Rails.application.routes.url_helpers.rails_blob_url(image, only_path: true) : nil
      }
    )
  end
end
