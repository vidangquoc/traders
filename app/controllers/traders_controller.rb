class TradersController < ApplicationController
  
  def index
    @search_params = {}
    @search_params[:performance_group] = params[:performance_group]
    @search_params[:max_risk] = params[:max_risk].to_i
    @search_params[:max_avarage_holding_days] = params[:max_avarage_holding_days]
    @traders = find_traders(@search_params)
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
  
  def find_traders(search_params)
    
    conditions = ''
    conditions += " AND traders.performance_group = '#{search_params[:performance_group]}' " if !search_params[:performance_group].blank?
    conditions += " AND trader_statistics.risk_score <= '#{search_params[:max_risk]}' " if @search_params[:max_risk] != -1
    conditions += " AND trader_statistics.avarage_holding_days <= '#{search_params[:max_avarage_holding_days]}' " if !search_params[:max_avarage_holding_days].blank?
    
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
      
      WHERE 1 #{conditions}
      
      ORDER BY trader_statistics.avg_profit_per_trade_among_all_trades DESC
    
    HEREDOC
    
    return Trader.find_by_sql(sql).to_a
    
  end
  
end
