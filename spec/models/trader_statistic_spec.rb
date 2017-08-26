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
  
end
