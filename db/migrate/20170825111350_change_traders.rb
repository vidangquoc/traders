class ChangeTraders < ActiveRecord::Migration
  def change
    add_column :traders, :risk_score, :integer, default: 0
    add_column :traders, :trades_per_week, :double, default: 0
    add_column :traders, :max_daily_drawdown, :double, default: 0
    add_column :traders, :max_weekly_drawdown, :double, default: 0
    add_column :traders, :max_yearly_drawdown, :double, default: 0
    add_column :traders, :avarage_holding_days, :double, default: 0
    add_column :traders, :profitable_week_percent, :double, default: 0
  end
end
