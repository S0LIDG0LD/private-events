class AddUsersRefToEvents < ActiveRecord::Migration[8.1]
  def change
    add_reference :events, :creator, index: { unique: true }, null: false, foreign_key: { to_table: :users, to_column: :id }
  end
end
