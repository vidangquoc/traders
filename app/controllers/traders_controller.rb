class TradersController < ApplicationController
  
  def update
    
    error_messages = []
    data = params[:data]
    
    data.each do |item|
      
      begin
        
        trader_nickname = item['nickname']
        risk_score = item['risk_score']
        
        trader = Trader.find_by(nickname: trader_nickname)
        
        if trader.nil?
          trader = Trader.create!(nickname: trader_nickname)
        end
        
        trader.update! risk_score: risk_score
        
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
