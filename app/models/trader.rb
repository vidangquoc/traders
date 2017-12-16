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
  
  def fix_data
    
    first_value = TraderValue.where(trader_id: self.id).order('in_date ASC').first;
    
    if(first_value)
      
      first_date = first_value.in_date
      
      previous_trader_value = nil
      
      first_date.upto(Date.today) do |date|
        
        trader_value = TraderValue.find_by({trader_id: self.id, in_date: date});
        
        if trader_value
          previous_trader_value = trader_value
        else
          previous_trader_value.duplicate(date) if previous_trader_value
        end
        
      end
      
    end
    
  end
  
end
