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
          trader_value.update! the_value: value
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

  def changes
    
    end_date = Date.today
    
    if( !TraderValue.where(in_date: end_date).any? )
      end_date = Date.yesterday
    end
      
    three_days = end_date - 3.days
    one_weeks = end_date - 1.week
    two_weeks = end_date - 2.weeks
    one_month = end_date - 1.month
    
    @three_days_changes = get_value_changes(three_days, end_date)
    @one_week_changes = get_value_changes(one_weeks, end_date)
    @two_weeks_changes = get_value_changes(two_weeks, end_date)
    @one_month_changes = get_value_changes(one_month, end_date)

  end
  
  private
  
  def get_value_changes(start_date, end_date)
    
    sql = <<-HEREDOC
    
      SELECT traders.nickname, changes.* from traders INNER JOIN
      (
        SELECT 
          end_date_values.trader_id, 
          end_date_values.the_value AS end_value, 
          start_date_values.the_value AS start_value,
          (end_date_values.the_value - start_date_values.the_value)*100/start_date_values.the_value AS value_change  
        FROM
        (
          SELECT * FROM trader_values WHERE in_date = '#{end_date.to_s(:db)}'
        ) 
        AS end_date_values INNER JOIN
        (
          SELECT * FROM trader_values WHERE in_date = '#{start_date.to_date.to_s(:db)}'
        ) AS start_date_values ON end_date_values.trader_id = start_date_values.trader_id
      
      ) AS changes ON traders.id = changes.trader_id
      
      ORDER BY changes.value_change DESC, nickname
    
    HEREDOC

    return TraderValue.find_by_sql(sql).to_a
    
  end
  
end
