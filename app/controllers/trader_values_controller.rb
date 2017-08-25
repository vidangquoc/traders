class TraderValuesController < ApplicationController
  
  def add_values
    
    error_messages = []
    data = params[:data]
    
    data.each do |item|
      
      begin
        
        trader_nickname = item['nickname']
        date = Date.parse(item['date']) rescue nil
        value = item['value']
        
        trader = Trader.find_by(nickname: trader_nickname)
        
        if trader.nil?
          trader = Trader.create!(nickname: trader_nickname)
        end
        
        trader_value = TraderValue.find_by({trader_id: trader.id, in_date: date})
        if trader_value
          trader_value.update_attribute :the_value, value
          trader_value.touch
        else
          TraderValue.create!({trader_id: trader.id, in_date: date, the_value: value})
        end
        
      rescue Exception => e
        error_messages.push( trader_nickname + " : " + e.message )
      end
    
    end
  
    if error_messages.count == 0
      render json: {}
    else
      render json: error_messages, status: :unprocessable_entity
    end
  
  end
  
end
