class AddUniqueIndexToAttendances < ActiveRecord::Migration[8.1]
  def change
    # This prevents the DB from ever having two rows with the same attendee AND event
    add_index :attendances, [ :attendee_id, :attended_event_id ], unique: true
  end
end
