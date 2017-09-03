class TradersController < ApplicationController
  
  def index
    
    @search_params = {}
    @search_params[:performance_group] = params[:performance_group]
    @search_params[:max_risk] = params[:max_risk].to_i
    @search_params[:max_avarage_holding_days] = params[:max_avarage_holding_days]
    @search_params[:min_last_12_month_profit] = params[:min_last_12_month_profit]
    @search_params[:min_traders_per_week] = params[:min_traders_per_week]
    @search_params[:max_daily_drawdown] = params[:max_daily_drawdown]
    @search_params[:sorted_column] = params[:sorted_column] 
    @search_params[:sorting_order] = params[:sorting_order]
    
    @traders = find_traders(@search_params)
    
    if request.format.json?
      render json: @traders and return
    end
  
  end

  def all_nicknames
    render json: find_traders().map(&:nickname);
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
  
  def find_traders(search_params = {})
    
    conditions = ''
    conditions += " AND traders.performance_group = '#{search_params[:performance_group]}' " if !search_params[:performance_group].blank?
    conditions += " AND trader_statistics.risk_score <= '#{search_params[:max_risk]}' " if search_params[:max_risk].to_i != 0
    conditions += " AND trader_statistics.avarage_holding_days <= '#{search_params[:max_avarage_holding_days]}' " if !search_params[:max_avarage_holding_days].blank?
    conditions += " AND trader_statistics.last_12_months_profit_in_percent >= #{search_params[:min_last_12_month_profit]}" if !search_params[:min_last_12_month_profit].blank?
    conditions += " AND trader_statistics.trades_per_week >= #{search_params[:min_traders_per_week]} " if !search_params[:min_traders_per_week].blank?
    conditions += " AND trader_statistics.max_daily_drawdown <= #{search_params[:max_daily_drawdown]} " if !search_params[:max_daily_drawdown].blank? 
    
    order = ''
    if !search_params[:sorted_column].blank?
      order += " ORDER BY #{search_params[:sorted_column]} "
      order += search_params[:sorting_order] == 'up' ? 'ASC' : "DESC"
    end
    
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
      
      #{order}
    
    HEREDOC
    
    return Trader.find_by_sql(sql).to_a
    
  end
  
end
