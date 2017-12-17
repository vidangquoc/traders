class TraderValuesController < ApplicationController
  
  def add_values
    
    error_messages = []
    data = params[:data]
    trader_nicknames = []
    
    data.each do |item|
      
      begin
        
        trader_nickname = item['nickname']
        performance_group = item['performance_group']
        date = Date.parse(item['date']) rescue nil
        value = item['value']
        profit = item['profit']
        trader_nicknames.push(trader_nickname);
        
        trader = Trader.find_by(nickname: trader_nickname)
        
        if trader.nil?
          trader = Trader.create!(nickname: trader_nickname, is_monitored: true, performance_group: performance_group)
        else
          trader.update_attributes is_monitored: true, performance_group: performance_group
        end
        
        trader_value = TraderValue.find_by({trader_id: trader.id, in_date: date})
        if trader_value
          trader_value.update! the_value: value, profit: profit
          trader_value.touch
        else
          TraderValue.create!({trader_id: trader.id, in_date: date, the_value: value, profit: profit})
        end
        
      rescue Exception => e
        error_messages.push( trader_nickname + " : " + e.message )
      end
    
    end
  
    Trader.where(['nickname NOT IN (?)', trader_nicknames]).update_all is_monitored: false  
  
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
      
    @changes = {
      "One Day" => get_value_changes(end_date - 1.days, end_date),
      "Three Days" => get_value_changes(end_date - 3.days, end_date),
      "One Week" => get_value_changes(end_date - 1.week, end_date),
      "Two Week" => get_value_changes(end_date - 2.weeks, end_date),
      "One Month" => get_value_changes(end_date - 1.month, end_date),
      "Two Months" => get_value_changes(end_date - 2.month, end_date),
      "Three Months" => get_value_changes(end_date - 3.month, end_date),
      "Four Months" => get_value_changes(end_date - 4.month, end_date),
    }

  end
  
  private
  
  def get_value_changes(start_date, end_date)
    
    sql = <<-HEREDOC
      SELECT traders.nickname, traders.performance_group, changes.*, trader_statistics.*  FROM
      traders
      INNER JOIN
      (
        #trader value changes
        SELECT 
          end_date_values.trader_id, 
          end_date_values.profit AS end_profit, 
          start_date_values.profit AS start_profit,
          (end_date_values.profit - start_date_values.profit)*100/start_date_values.the_value AS value_change  
        FROM
        (
          SELECT * FROM trader_values WHERE in_date = '#{end_date.to_s(:db)}'
        ) 
        AS end_date_values INNER JOIN
        (
          SELECT * FROM trader_values WHERE in_date = '#{start_date.to_date.to_s(:db)}'
        ) AS start_date_values ON end_date_values.trader_id = start_date_values.trader_id
      
      ) AS
      
      changes ON traders.id = changes.trader_id
      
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
      
      ORDER BY changes.value_change DESC, nickname
    
    HEREDOC
    
    changes = TraderValue.find_by_sql(sql).to_a
    avarage = changes.count > 0 ? changes.sum{|change| change.value_change.to_f}/changes.count.to_f : nil

    return {
      changes: changes,
      avarage: avarage
    }
    
  end
  
end
