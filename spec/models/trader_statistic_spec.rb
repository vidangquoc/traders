require 'rails_helper'

RSpec.describe TraderStatistic, type: :model do
  
  it { is_expected.to validate_presence_of(:trader_id) }
  it { is_expected.to validate_uniqueness_of(:trader_id).scoped_to(:in_date) }
  
  it { is_expected.to validate_presence_of(:in_date) }
  
  it { is_expected.to validate_presence_of(:risk_score) }
  it { is_expected.to validate_numericality_of(:risk_score) }
  
  it { is_expected.to validate_presence_of(:trades_per_week) }
  it { is_expected.to validate_numericality_of(:trades_per_week) }
  
  it { is_expected.to validate_presence_of(:max_daily_drawdown) }
  it { is_expected.to validate_numericality_of(:max_daily_drawdown) }
  
  it { is_expected.to validate_presence_of(:max_weekly_drawdown) }
  it { is_expected.to validate_numericality_of(:max_weekly_drawdown) }
  
  it { is_expected.to validate_presence_of(:max_yearly_drawdown) }
  it { is_expected.to validate_numericality_of(:max_yearly_drawdown) }
  
  it { is_expected.to validate_presence_of(:avarage_holding_days) }
  it { is_expected.to validate_numericality_of(:avarage_holding_days) }
  
  it { is_expected.to validate_presence_of(:profitable_week_percent) }
  it { is_expected.to validate_numericality_of(:profitable_week_percent) }
  
  it { is_expected.to validate_presence_of(:last_12_months_profit_in_percent) }
  it { is_expected.to validate_numericality_of(:last_12_months_profit_in_percent) }
  
  it { is_expected.to validate_presence_of(:total_trades) }
  it { is_expected.to validate_numericality_of(:total_trades) }
  
  it { is_expected.to validate_presence_of(:profitable_trades_in_percent) }
  it { is_expected.to validate_numericality_of(:profitable_trades_in_percent) }
  
  it { is_expected.to validate_presence_of(:avarage_profit_per_trade_in_percent) }
  it { is_expected.to validate_numericality_of(:avarage_profit_per_trade_in_percent) }
  
  it { is_expected.to validate_presence_of(:avarage_loss_per_trade_in_percent) }
  it { is_expected.to validate_numericality_of(:avarage_loss_per_trade_in_percent) }
  
  it { is_expected.to validate_presence_of(:trades_in_stocks_in_percent) }
  it { is_expected.to validate_numericality_of(:trades_in_stocks_in_percent) }
  
  it { is_expected.to validate_presence_of(:trades_in_cryptos_in_percent) }
  it { is_expected.to validate_numericality_of(:trades_in_cryptos_in_percent) }
  
  it { is_expected.to validate_presence_of(:trades_in_currencies_in_percent) }
  it { is_expected.to validate_numericality_of(:trades_in_currencies_in_percent) }
  
  it { is_expected.to validate_presence_of(:trades_in_commodities_in_percent) }
  it { is_expected.to validate_numericality_of(:trades_in_commodities_in_percent) }
  
  it { is_expected.to validate_presence_of(:trades_in_indices_in_percent) }
  it { is_expected.to validate_numericality_of(:trades_in_indices_in_percent) }
  
  it { is_expected.to validate_presence_of(:trades_in_people_in_percent) }
  it { is_expected.to validate_numericality_of(:trades_in_people_in_percent) }
  
  it { is_expected.to validate_presence_of(:trades_in_etfs_in_percent) }
  it { is_expected.to validate_numericality_of(:trades_in_etfs_in_percent) }
  
  it { is_expected.to validate_presence_of(:active_since) }
  
  it { is_expected.to validate_presence_of(:avg_profit_per_trade_among_all_trades) }
  it { is_expected.to validate_numericality_of(:avg_profit_per_trade_among_all_trades) }
  
  it { is_expected.to validate_presence_of(:profit_potential_score) }
  it { is_expected.to validate_numericality_of(:profit_potential_score) }
  
  it { is_expected.to validate_numericality_of(:number_of_copiers) }
  
end
