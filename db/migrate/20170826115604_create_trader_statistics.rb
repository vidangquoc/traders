class CreateTraderStatistics < ActiveRecord::Migration
  def change
    create_table :trader_statistics do |t|
      t.integer  "trader_id"
      t.date     "in_date" 
      t.integer  "risk_score",              limit: 4,   default: 0
      t.float    "trades_per_week",         limit: 53,  default: 0.0
      t.float    "max_daily_drawdown",      limit: 53,  default: 0.0
      t.float    "max_weekly_drawdown",     limit: 53,  default: 0.0
      t.float    "max_yearly_drawdown",     limit: 53,  default: 0.0
      t.float    "avarage_holding_days",    limit: 53,  default: 0.0
      t.float    "profitable_week_percent", limit: 53,  default: 0.0
      t.timestamps null: false
    end
  end
end
