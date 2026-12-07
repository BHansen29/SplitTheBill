class AddStatusToTripGroups < ActiveRecord::Migration[7.2]
  def change
    add_column :trip_groups, :status, :string, default: "pending"
  end
end
