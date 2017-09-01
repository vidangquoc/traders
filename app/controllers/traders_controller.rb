class TradersController < ApplicationController
  
  def index
    @traders = find_traders
  end
  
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
  
  def monitored_traders
    render json: Trader.where(is_monitored: true).to_a
  end
  
  private
  
  def find_traders(params = {})
    
    sql = <<-HEREDOC
      SELECT traders.nickname, trader_statistics.*  FROM
      traders
      INNER JOIN
      (
        SELECT trader_statistics.* FROM
        trader_statistics
        INNER JOIN
        (
          SELECT trader_id, MAX(in_date) AS max_date FROM trader_statistics GROUP BY trader_id
        )
        AS
        max_dates ON trader_statistics.trader_id = max_dates.trader_id
        WHERE trader_statistics.in_date = max_dates.max_date
      ) AS
      
      trader_statistics ON traders.id = trader_statistics.trader_id
      
      #WHERE trader_statistics.avarage_holding_days < 10
      
      ORDER BY trader_statistics.profit_potential_score DESC
    
    HEREDOC
    
    return Trader.find_by_sql(sql).to_a
    
  end
  
end
