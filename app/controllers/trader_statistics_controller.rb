class TraderStatisticsController < ApplicationController
  
  def update_statistic
    
    error_message = nil
      
    begin
      
      statistic = params['statistic']
      trader_nickname = statistic['nickname']
      in_date = Date.parse(statistic['in_date']) rescue nil
      
      trader = Trader.find_by(nickname: trader_nickname) || Trader.create!(nickname: trader_nickname)
      trader.update_attribute :performance_group, statistic['performance_group']
      statistic['trader_id'] = trader.id
      statistic = statistic.except(:nickname, :performance_group)
      
      trader_statistic = TraderStatistic.find_by({trader_id: trader.id, in_date: in_date})
      if trader_statistic
        trader_statistic.update! statistic.permit!
        trader_statistic.touch
      else
        TraderStatistic.create! statistic.permit!
      end
      
    rescue Exception => e
      puts e.message
      error_message = e.message;
    end
  
    if error_message.nil?
      render json: {}
    else
      render json: {message: error_message}, status: :unprocessable_entity
    end
  
  end

  private
  
  def statistic_params
  end
  
end
