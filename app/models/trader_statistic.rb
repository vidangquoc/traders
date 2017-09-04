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
  
  validates :number_of_copiers, {
    :numericality => true,
  }
  
  def calculate_extra_statistics
    self.update_attribute :avg_profit_per_trade_among_all_trades, calculate_avarage_profit_per_trade_among_all_trades
    self.update_attribute :profit_potential_score, calculate_profit_potential_score
  end
  
  private
  
  def calculate_avarage_profit_per_trade_among_all_trades
    avg_profit = self.avarage_profit_per_trade_in_percent.to_f; # avarage profit per trade among profitable trades in percent
    avg_loss = self.avarage_loss_per_trade_in_percent.to_f; # avarage loss per trade among lost trades in percent
    profitable_trades = self.profitable_trades_in_percent.to_f; #profitable traders in percent
    avg_profit_per_trade_among_all_trades = ( avg_profit*profitable_trades - avg_loss*(100 - profitable_trades) )/100;
    return avg_profit_per_trade_among_all_trades.round(2)
  end
  
  def calculate_profit_potential_score
    (self.avg_profit_per_trade_among_all_trades.to_f*self.trades_per_week.to_f).round(2);
  end
  
end
