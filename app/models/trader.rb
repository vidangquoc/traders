class Trader < ActiveRecord::Base
  
  validates :nickname, {
    :presence => true,
    :uniqueness => {:case_sensitive => false}
  }
  
  validates :risk_score, {
    :numericality => {allow_nil: true}
  }
  
  has_one :trader_value
end
