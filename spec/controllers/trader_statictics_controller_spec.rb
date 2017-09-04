require 'rails_helper'

RSpec.describe TraderStatisticsController, type: :controller do
  
  describe 'POST update_statistic' do
  
    before :each do
      @statistic = {
        nickname: 'vidaica',
        performance_group: 'stellar',
        in_date: '2017-8-25',
        trades_per_week: '10.5',
        max_daily_drawdown: '15.5',
        max_weekly_drawdown: '20.5',
        max_yearly_drawdown: '40.3',
        avarage_holding_days: '10.2',
        profitable_week_percent: '60.3',
        last_12_months_profit_in_percent: '45.5',
        total_trades: '500',
        profitable_trades_in_percent: '60.1',
        avarage_profit_per_trade_in_percent: '15.2',
        avarage_loss_per_trade_in_percent: '10.1',
        trades_in_stocks_in_percent: '50.1',
        trades_in_cryptos_in_percent: '20.1',
        trades_in_currencies_in_percent: '10.1',
        trades_in_commodities_in_percent: '5.1',
        trades_in_indices_in_percent: '5.1',
        trades_in_people_in_percent: '9.1',
        trades_in_etfs_in_percent: '0.4',
        active_since: '2015-8-20',
        avg_profit_per_trade_among_all_trades: '40.1',
        profit_potential_score: '500.01',
        number_of_copiers: '20',
      }
    end
    
    it "resposes with 200" do
      post :update_statistic, statistic: @statistic
      should respond_with 200
    end
    
    it "creates the trader and insert values" do
      
      post :update_statistic, statistic: @statistic
      
      trader = Trader.find_by(nickname: 'vidaica')
      expect(trader).not_to be nil
      expect(trader.performance_group).to eq 'stellar'
      
      trader_statistic = TraderStatistic.find_by(trader_id: trader.id)
      expect(trader_statistic).not_to be nil
      expect(trader_statistic.in_date.strftime("%Y-%m-%d")).to eq '2017-08-25'
      expect(trader_statistic.trades_per_week.to_s).to eq @statistic[:trades_per_week]
      expect(trader_statistic.max_daily_drawdown.to_s).to eq @statistic[:max_daily_drawdown]
      expect(trader_statistic.max_weekly_drawdown.to_s).to eq @statistic[:max_weekly_drawdown]
      expect(trader_statistic.max_yearly_drawdown.to_s).to eq @statistic[:max_yearly_drawdown]
      expect(trader_statistic.avarage_holding_days.to_s).to eq @statistic[:avarage_holding_days]
      expect(trader_statistic.profitable_week_percent.to_s).to eq @statistic[:profitable_week_percent]
      expect(trader_statistic.last_12_months_profit_in_percent.to_s).to eq @statistic[:last_12_months_profit_in_percent]
      expect(trader_statistic.total_trades.to_s).to eq @statistic[:total_trades]
      expect(trader_statistic.profitable_trades_in_percent.to_s).to eq @statistic[:profitable_trades_in_percent]
      expect(trader_statistic.avarage_profit_per_trade_in_percent.to_s).to eq @statistic[:avarage_profit_per_trade_in_percent]
      expect(trader_statistic.avarage_loss_per_trade_in_percent.to_s).to eq @statistic[:avarage_loss_per_trade_in_percent]
      expect(trader_statistic.trades_in_stocks_in_percent.to_s).to eq @statistic[:trades_in_stocks_in_percent]
      expect(trader_statistic.trades_in_cryptos_in_percent.to_s).to eq @statistic[:trades_in_cryptos_in_percent]
      expect(trader_statistic.trades_in_currencies_in_percent.to_s).to eq @statistic[:trades_in_currencies_in_percent]
      expect(trader_statistic.trades_in_commodities_in_percent.to_s).to eq @statistic[:trades_in_commodities_in_percent]
      expect(trader_statistic.trades_in_indices_in_percent.to_s).to eq @statistic[:trades_in_indices_in_percent]
      expect(trader_statistic.trades_in_people_in_percent.to_s).to eq @statistic[:trades_in_people_in_percent]
      expect(trader_statistic.trades_in_etfs_in_percent.to_s).to eq @statistic[:trades_in_etfs_in_percent]
      expect(trader_statistic.active_since.strftime("%Y-%m-%d")).to eq '2015-08-20'
      expect(trader_statistic.avg_profit_per_trade_among_all_trades.to_s).to eq @statistic[:avg_profit_per_trade_among_all_trades]
      expect(trader_statistic.profit_potential_score.to_s).to eq @statistic[:profit_potential_score]
      expect(trader_statistic.number_of_copiers.to_s).to eq @statistic[:number_of_copiers]
    end
    
    it "does not create a new trader if one exists" do
      
      trader = FactoryGirl.create :trader, nickname: @statistic[:nickname]
      post :update_statistic, statistic: @statistic
      
      expect(Trader.count).to be 1
      
      trader_statistic = TraderStatistic.find_by(trader_id: trader.id)
      expect(trader_statistic).not_to be nil
      expect(trader_statistic.in_date.strftime("%Y-%m-%d")).to eq '2017-08-25'
       
    end
    
    it "updates statistic record if one exists for the specified date" do
      
      trader = FactoryGirl.create :trader, nickname: @statistic[:nickname]
      
      existing_statistic = @statistic.except(:nickname, :performance_group)
      existing_statistic[:trader_id] = trader.id
      trader_statistic = FactoryGirl.create :trader_statistic, existing_statistic
      
      @statistic[:trades_per_week] = '100.1'
      post :update_statistic, statistic: @statistic
      
      expect(Trader.count).to be 1
      expect(TraderStatistic.count).to be 1
      expect(trader_statistic.reload.trades_per_week.to_s).to eq '100.1'
      
    end
    
    it "returns error message if data is invalid" do
      @statistic[:trades_per_week] = nil
      post :update_statistic, statistic: @statistic
      expect(response.status).to eq 422
    end
    
  end

end
