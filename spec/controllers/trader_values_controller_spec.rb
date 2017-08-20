require 'rails_helper'

RSpec.describe TraderValuesController, type: :controller do
  
  describe 'POST add_values' do
    
    before :each do
      
    end
    
    it "resposes with 200" do
      post :add_values, data: []
      should respond_with 200
    end
    
    it "creates traders and insert values" do
      
      post :add_values, data: [{trader_nick: 'vidaica', date: '2017-8-20', value: '5000.02'}]
      
      trader = Trader.find_by(nickname: 'vidaica')
      expect(trader).not_to be nil
      
      trader_value = TraderValue.find_by(trader_id: trader.id)
      expect(trader_value).not_to be nil
      expect(trader_value.in_date.strftime("%Y-%m-%d")).to eq '2017-08-20'
      
    end
    
    it "does not create a new trader if one exists" do
      
      trader = FactoryGirl.create :trader, nickname: 'vidaica'
      post :add_values, data: [{trader_nick: 'vidaica', date: '2017-8-20', value: '5000.02'}]
      
      expect(Trader.count).to be 1
      
      trader_value = TraderValue.find_by(trader_id: trader.id)
      expect(trader_value).not_to be nil
      expect(trader_value.in_date.strftime("%Y-%m-%d")).to eq '2017-08-20'
       
    end
    
    it "updates value if one exist for the specified date" do
      
      trader = FactoryGirl.create :trader, nickname: 'vidaica'
      trader_value = FactoryGirl.create :trader_value, trader_id: trader.id, in_date: '2017-08-20', the_value: '1000'
      
      post :add_values, data: [{trader_nick: 'vidaica', date: '2017-8-20', value: '5000.02'}]
      
      expect(Trader.count).to be 1
      expect(TraderValue.count).to be 1
      expect(trader_value.reload.the_value.to_s).to eq '5000.02'
      
    end
    
    it "creates the right number of value" do
      
      post :add_values, data: [{trader_nick: 'vidaica', date: '2017-8-20', value: '5000.02'},
                               {trader_nick: 'lamdaica', date: '2017-8-20', value: '100.000'}
                              ]
      
      expect(Trader.count).to be 2
      expect(TraderValue.count).to be 2
      
    end
    
    it "returns error messages if data is invalid" do
      post :add_values, data: [{trader_nick: 'vidaica', date: '', value: '5000.02'},
                               {trader_nick: 'lamdaica', date: '2017-8-20', value: ''}
                              ]
      
      expect(response.status).to eq 422
      expect(JSON.parse(response.body).count).to eq 2
      
    end
    
  end

end
