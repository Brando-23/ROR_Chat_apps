class RemoveReceiverIdFromMessages < ActiveRecord::Migration[6.1]
  def change
    remove_column :messages, :receiver_id, :integer
  end
end
