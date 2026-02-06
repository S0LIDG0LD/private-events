class CreateEventInvitations < ActiveRecord::Migration[8.1]
  def change
    create_table :event_invitations do |t|
      t.references :invitee, null: false, foreign_key: { to_table: :users, to_column: :id }
      t.references :event, null: false, foreign_key: { to_table: :events, to_column: :id }

      t.timestamps
    end

    # This prevents the DB from ever having two rows with the same invitee AND event
    add_index :event_invitations, [ :invitee_id, :event_id ], unique: true
  end
end
