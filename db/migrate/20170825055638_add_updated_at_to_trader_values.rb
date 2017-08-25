class AddUpdatedAtToTraderValues < ActiveRecord::Migration
  def change
    add_column :trader_values, :updated_at, :datetime
  end
end
