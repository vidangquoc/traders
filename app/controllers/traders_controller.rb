class TradersController < ApplicationController
  
  def index
    
    @search_params = params.slice(
      :performance_group,
      :monitored_performance,
      :max_risk,
      :max_avarage_holding_days,
      :min_last_12_month_profit,
      :min_traders_per_week,
      :max_yearly_drawdown,
      :min_avarage_profit_per_trade,
      :max_trades_in_cryptos_in_percent,
      :is_monitored,
      :sorted_column,
      :sorting_order
    )
   
    @traders = find_traders(@search_params)
    
  end

  def all_nicknames
    render json: find_traders({include_trade_in_people: true}).map(&:nickname)
  end
  
  def edit
    session[:return_url] = params[:return].blank? ? "/traders" : params[:return];
    @trader = Trader.find( params[:id] )
  end
  
  def update
    @trader = Trader.find( params[:id] )
    @trader.attributes = trader_params
    @trader.save!
    render "edit"
  end
  
  def fix_data
    Trader.where(is_monitored: true).each do |trader|
      trader.fix_data
    end
    render text: 'Fixed!'
  end
  
  
  #def update
  #  
  #  error_messages = []
  #  data = params[:data]
  #  
  #  data.each do |item|
  #    
  #    begin
  #      
  #      trader_nickname = item['nickname']
  #      risk_score = item['risk_score']
  #      
  #      trader = Trader.find_by(nickname: trader_nickname)
  #      
  #      if trader.nil?
  #        trader = Trader.create!(nickname: trader_nickname)
  #      end
  #      
  #      trader.update! risk_score: risk_score
  #      
  #    rescue Exception => e
  #      error_messages.push( trader_nickname + " : " + e.message )
  #    end
  #  
  #  end
  #
  #  if error_messages.count == 0
  #    render json: {}
  #  else
  #    render json: error_messages, status: :unprocessable_entity
  #  end
  #  
  #end
  
  def monitored_traders
    render json: Trader.where(is_monitored: true).to_a
  end
  
  private
  
  def find_traders(search_params = {})
    
    conditions = "";
    conditions += " AND trader_statistics.trades_in_people_in_percent < 10 " if search_params[:include_trade_in_people].blank?
    conditions += " AND traders.performance_group = '#{search_params[:performance_group]}' " if !search_params[:performance_group].blank?
    conditions += monitored_performance_search_condition(search_params[:monitored_performance]);
    conditions += " AND traders.is_monitored = #{search_params[:is_monitored] == '1' ? 'TRUE' : 'FALSE' } " if !search_params[:is_monitored].blank?
    conditions += " AND trader_statistics.risk_score <= '#{search_params[:max_risk]}' " if search_params[:max_risk].to_i != 0
    conditions += " AND trader_statistics.avarage_holding_days <= '#{search_params[:max_avarage_holding_days]}' " if !search_params[:max_avarage_holding_days].blank?
    conditions += " AND trader_statistics.last_12_months_profit_in_percent >= #{search_params[:min_last_12_month_profit]}" if !search_params[:min_last_12_month_profit].blank?
    conditions += " AND trader_statistics.trades_per_week >= #{search_params[:min_traders_per_week]} " if !search_params[:min_traders_per_week].blank?
    conditions += " AND trader_statistics.max_yearly_drawdown <= #{search_params[:max_yearly_drawdown]} " if !search_params[:max_yearly_drawdown].blank?
    conditions += " AND trader_statistics.avg_profit_per_trade_among_all_trades >= #{search_params[:min_avarage_profit_per_trade]} " if !search_params[:min_avarage_profit_per_trade].blank?
    conditions += " AND trader_statistics.trades_in_cryptos_in_percent <= #{search_params[:max_trades_in_cryptos_in_percent]} " if !search_params[:max_trades_in_cryptos_in_percent].blank? 
    
    order = ''
    if !search_params[:sorted_column].blank?
      order += " ORDER BY #{search_params[:sorted_column]} "
      order += search_params[:sorting_order] == 'up' ? 'ASC' : "DESC"
    end
    
    sql = <<-HEREDOC
      SELECT traders.id, traders.nickname, traders.monitored_performance, trader_statistics.*  FROM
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
  
  def monitored_performance_search_condition( group )
    if group.blank? then
      "";
    else
      if( group == 'good' ) then
        " AND traders.monitored_performance IN ('good', 'excellant') ";
      else
        " AND traders.monitored_performance IN ('bad', 'unknown', 'unable_to_copied') ";
      end
    end
  end
  
  def trader_params
    params.require(:trader).permit(:nickname, :monitored_performance)
  end
  
end
