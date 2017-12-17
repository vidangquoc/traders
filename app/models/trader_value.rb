class TraderValue < ActiveRecord::Base
  
  validates :trader_id, {
    :presence => true,
    :uniqueness => { scope: :in_date },
  }
  validates :in_date, {
    :presence => true,
  }
  validates :the_value, {
    :presence => true,
  }
  validates :profit, {
    :presence => true,
  }
  
  belongs_to :trader
  
  def duplicate(in_date)
    TraderValue.create!({trader_id: self.trader_id, in_date: in_date, the_value: self.the_value, profit: self.profit});
  end
  
end
