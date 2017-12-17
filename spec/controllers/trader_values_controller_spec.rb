require 'rails_helper'

RSpec.describe TraderValuesController, type: :controller do
  
  describe 'POST add_values' do
    
    it "resposes with 200" do
      post :add_values, data: []
      should respond_with 200
    end
    
    it "creates traders and insert values" do
      
      post :add_values, data: [{nickname: 'vidaica', date: '2017-8-20', value: '5000.02', profit: '2000.2'}]
      
      trader = Trader.find_by(nickname: 'vidaica')
      expect(trader).not_to be nil
      
      trader_value = TraderValue.find_by(trader_id: trader.id)
      expect(trader_value).not_to be nil
      expect(trader_value.in_date.strftime("%Y-%m-%d")).to eq '2017-08-20'
      
    end
    
    it "does not create a new trader if one exists" do
      
      trader = FactoryGirl.create :trader, nickname: 'vidaica'
      post :add_values, data: [{nickname: 'vidaica', date: '2017-8-20', value: '5000.02', profit: '2000.2'}]
      
      expect(Trader.count).to be 1
      
      trader_value = TraderValue.find_by(trader_id: trader.id)
      expect(trader_value).not_to be nil
      expect(trader_value.in_date.strftime("%Y-%m-%d")).to eq '2017-08-20'
       
    end
    
    it "updates 'is_monitored' attribute of parent traders to true" do
      trader = FactoryGirl.create :trader, nickname: 'vidaica', is_monitored: false
      post :add_values, data: [{nickname: 'vidaica', date: '2017-8-20', value: '5000.02', profit: '2000.2'}]
      expect(trader.reload.is_monitored).to be true
    end
    
    it "updates 'is_monitored' attribute of other traders to false " do
      not_monitored_trader = FactoryGirl.create :trader, nickname: 'not_monitored', is_monitored: true
      FactoryGirl.create :trader, nickname: 'vidaica', is_monitored: false
      post :add_values, data: [{nickname: 'vidaica', date: '2017-8-20', value: '5000.02', profit: '2000.2'}]
      
      expect(not_monitored_trader.reload.is_monitored).to be false
    end
    
    it "can update performance group of traders" do
      trader = FactoryGirl.create :trader, nickname: 'vidaica', performance_group: 'raising'
      post :add_values, data: [{nickname: 'vidaica', performance_group: 'stellar', date: '2017-8-20', value: '5000.02', profit: '2000.2'}]
      expect(trader.reload.performance_group).to eq 'stellar'
    end
    
    it "updates value if one exist for the specified date" do
      
      trader = FactoryGirl.create :trader, nickname: 'vidaica'
      trader_value = FactoryGirl.create :trader_value, trader_id: trader.id, in_date: '2017-08-20', the_value: '1000', profit: '600'
      
      post :add_values, data: [{nickname: 'vidaica', date: '2017-8-20', value: '5000.02', profit: '3000'}]
      
      expect(Trader.count).to be 1
      expect(TraderValue.count).to be 1
      expect(trader_value.reload.the_value.to_s).to eq '5000.02'
      expect(trader_value.reload.profit.to_s).to eq '3000'
    end
    
    it "creates the right number of value" do
      
      post :add_values, data: [{nickname: 'vidaica', date: '2017-8-20', value: '5000.02', profit: '2000.2'},
                               {nickname: 'lamdaica', date: '2017-8-20', value: '100.000', profit: '2000.2'}
                              ]
      
      expect(Trader.count).to be 2
      expect(TraderValue.count).to be 2
      
    end
    
    it "returns error messages if data is invalid" do
      post :add_values, data: [{nickname: 'vidaica', date: '', value: '5000.02', profit: '2000.2'},
                               {nickname: 'lamdaica', date: '2017-8-20', value: '', profit: '2000.2'},
                               {nickname: 'lamdaica', date: '2017-8-20', value: '2000', profit: ''}
                              ]
      
      expect(response.status).to eq 422
      expect(JSON.parse(response.body).count).to eq 3
      
    end
    
  end

end
