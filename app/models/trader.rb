class Trader < ActiveRecord::Base
  
  PERFORMANCE_GROUPS = {
    'stellar' => 'Stellar',
    'potential' => 'Potential',
    'stable' => 'Stable',
    'raising' => 'Raising',
  }
  
  has_one :trader_value
  
  validates :nickname, {
    :presence => true,
    :uniqueness => {:case_sensitive => false}
  }
  
  validates :risk_score, {
    :numericality => {allow_nil: true}
  }
  
  validates :performance_group, {
    :inclusion => { :in => PERFORMANCE_GROUPS.keys.map(&:to_s), allow_nil: true }
  }
  
end
