class AddTotalTradesToTraderStatistics < ActiveRecord::Migration
  def change
    add_column :trader_statistics, :last_12_months_profit_in_percent, :float, default: 0
    add_column :trader_statistics, :total_trades, :integer, default: 0
    add_column :trader_statistics, :profitable_trades_in_percent, :float, defaut: 0
    add_column :trader_statistics, :avarage_profit_per_trade_in_percent, :float, defaut: 0
    add_column :trader_statistics, :avarage_loss_per_trade_in_percent, :float, defaut: 0
    add_column :trader_statistics, :trades_in_stocks_in_percent, :float, defaut: 0
    add_column :trader_statistics, :trades_in_cryptos_in_percent, :float, defaut: 0
    add_column :trader_statistics, :trades_in_currencies_in_percent, :float, defaut: 0
    add_column :trader_statistics, :trades_in_commodities_in_percent, :float, defaut: 0
    add_column :trader_statistics, :trades_in_indices_in_percent, :float, defaut: 0
    add_column :trader_statistics, :trades_in_people_in_percent, :float, defaut: 0
  end
end
