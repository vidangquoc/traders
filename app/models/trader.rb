class Trader < ActiveRecord::Base
  
  PERFORMANCE_GROUPS = {
    'stellar' => 'Stellar',
    'most_copied' => 'Most Copied',
    'raising' => 'Raising',
  }
  
  MONITORED_PERFORMANCES = {
    'excellant' => 'Excellant',
    'good' => 'Good',
    'bad' => 'Bad',
    'unknown' => 'Unknown',
    'unable_to_copied' => 'Unable to Copy',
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
