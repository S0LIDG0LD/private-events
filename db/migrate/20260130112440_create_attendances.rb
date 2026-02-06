class CreateAttendances < ActiveRecord::Migration[8.1]
  def change
    create_table :attendances do |t|
      t.references :attendee, null: false, foreign_key: { to_table: :users, to_column: :id }
      t.references :attended_event, null: false, foreign_key: { to_table: :events, to_column: :id }

      t.timestamps
    end
  end
end
