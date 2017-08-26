class TraderStatistic < ActiveRecord::Base
  
  validates :trader_id, {
    :presence => true,
    :uniqueness => { scope: :in_date },
  }
  
  validates :in_date, {
    :presence => true,
  }
  
  validates :risk_score, {
    :presence => true,
    :numericality => true,
  }
  
  validates :trades_per_week, {
    :presence => true,
    :numericality => true,
  }
  
  validates :max_daily_drawdown, {
    :presence => true,
    :numericality => true,
  }
  
  validates :max_weekly_drawdown, {
    :presence => true,
    :numericality => true,
  }
  
  validates :max_yearly_drawdown, {
    :presence => true,
    :numericality => true,
  }
  
  validates :avarage_holding_days, {
    :presence => true,
    :numericality => true,
  }
  
  validates :profitable_week_percent, {
    :presence => true,
    :numericality => true,
  }
  
end
