class AddNumberOfCopiersToTraderStatistics < ActiveRecord::Migration
  def change
    add_column :trader_statistics, :number_of_copiers, :integer, default: 0
  end
end
