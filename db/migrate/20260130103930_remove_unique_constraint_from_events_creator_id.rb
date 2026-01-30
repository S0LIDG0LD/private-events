class RemoveUniqueConstraintFromEventsCreatorId < ActiveRecord::Migration[8.1]
  def change
    # Remove the existing strict index
    remove_index :events, :creator_id if index_exists?(:events, :creator_id)
    
    # Add a standard index (unique: false is the default)
    add_index :events, :creator_id
  end
end
