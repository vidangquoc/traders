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
  
  validates :last_12_months_profit_in_percent, {
    :presence => true,
    :numericality => true,
  }
  
  validates :total_trades, {
    :presence => true,
    :numericality => true,
  }
  
  validates :profitable_trades_in_percent, {
    :presence => true,
    :numericality => true,
  }
  
  validates :avarage_profit_per_trade_in_percent, {
    :presence => true,
    :numericality => true,
  }
  
  validates :avarage_loss_per_trade_in_percent, {
    :presence => true,
    :numericality => true,
  }
  
  validates :trades_in_stocks_in_percent, {
    :presence => true,
    :numericality => true,
  }
  
  validates :trades_in_cryptos_in_percent, {
    :presence => true,
    :numericality => true,
  }
  
  validates :trades_in_currencies_in_percent, {
    :presence => true,
    :numericality => true,
  }
  
  validates :trades_in_commodities_in_percent, {
    :presence => true,
    :numericality => true,
  }
  
  validates :trades_in_indices_in_percent, {
    :presence => true,
    :numericality => true,
  }
  
  validates :trades_in_people_in_percent, {
    :presence => true,
    :numericality => true,
  }
  
  validates :trades_in_etfs_in_percent, {
    :presence => true,
    :numericality => true,
  }
  
  validates :active_since, {
    :presence => true,
  }
  
  validates :avg_profit_per_trade_among_all_trades, {
    :presence => true,
    :numericality => true,
  }
  
  validates :profit_potential_score, {
    :presence => true,
    :numericality => true,
  }
  
end
