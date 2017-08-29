class AddProfitPotentialScoreToTraderStatistics < ActiveRecord::Migration
  def change
    add_column :trader_statistics, :avg_profit_per_trade_among_all_trades, :float, defaut: 0
    add_column :trader_statistics, :profit_potential_score, :float, defaut: 0
  end
end
