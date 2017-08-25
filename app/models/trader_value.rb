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
  
  belongs_to :trader
  
end
