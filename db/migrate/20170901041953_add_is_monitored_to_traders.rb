class AddIsMonitoredToTraders < ActiveRecord::Migration
  def change
    add_column :traders, :is_monitored, :boolean, default: false
  end
end
