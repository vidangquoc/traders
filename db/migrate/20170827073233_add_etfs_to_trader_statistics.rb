class AddEtfsToTraderStatistics < ActiveRecord::Migration
  def change
    add_column :trader_statistics, :trades_in_etfs_in_percent, :float, defaut: 0
    add_column :trader_statistics, :active_since, :date
  end
end
