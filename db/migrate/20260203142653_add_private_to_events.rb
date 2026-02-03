class AddPrivateToEvents < ActiveRecord::Migration[8.1]
  def change
    # events are private unless the creator makes them public
    add_column :events, :private, :boolean, default: true
  end
end
