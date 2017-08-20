class TraderValue < ActiveRecord::Base
  validates :trader_id, {
    :presence => true,
  }
  validates :in_date, {
    :presence => true,
  }
  validates :the_value, {
    :presence => true,
  }
end
