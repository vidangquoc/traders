class Trader < ActiveRecord::Base
  validates :nickname, {
    :presence => true,
    :uniqueness => {:case_sensitive => false}
  }
  
  has_one :trader_value
end
