class AddPerformanceGroupToTraders < ActiveRecord::Migration
  def change
    add_column :traders, :performance_group, :string
  end
end
