class AddMonitoredPerformanceToTraders < ActiveRecord::Migration
  def change
    add_column :traders, :monitored_performance, :string, default: 'good'
  end
end
