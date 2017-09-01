require 'rails_helper'

RSpec.describe TradersController, type: :controller do
  
  describe 'POST add_values' do
    
    it "resposes with 200" do
      post :update, data: []
      should respond_with 200
    end
    
    it "creates traders and insert risk scores" do
      
      post :update, data: [{nickname: 'vidaica', risk_score: '5'}]
      
      trader = Trader.find_by(nickname: 'vidaica')
      expect(trader).not_to be nil
      expect(trader .risk_score).to eq 5
      
    end
    
    it "does not create a new trader if one exists" do
      
      trader = FactoryGirl.create :trader, nickname: 'vidaica'
      post :update, data: [{nickname: 'vidaica', risk_score: '8'}]
      
      expect(Trader.count).to be 1
      expect(trader.reload.risk_score).to eq 8
       
    end
    
    it "creates the right number of traders" do
      post :update, data: [
                            {nickname: 'vidaica', risk_score: '1'},
                            {nickname: 'lamdaica', risk_score: '2'}
                          ]
      
      expect(Trader.count).to be 2
    end
    
    it "returns error messages if data is invalid" do
      post :update, data: [
                            {nickname: 'vidaica', risk_score: 'abc'},
                            {nickname: 'lamdaica', risk_score: 'x19'}
                          ]

      expect(response.status).to eq 422
      expect(JSON.parse(response.body).count).to eq 2
      
    end
    
  end
  
  describe 'GET monitored_traders' do
    
    before :each do
      [
        {nickname: 'monitored_1', is_monitored: true},
        {nickname: 'monitored_2', is_monitored: true},
        {nickname: 'monitored_3', is_monitored: true},
        {nickname: 'un-monitored_1', is_monitored: false},
        {nickname: 'un-monitored_2', is_monitored: false},
        {nickname: 'un-monitored_3', is_monitored: false},
      ].each do |trader|
        FactoryGirl.create :trader, trader
      end
    end
    
    it "resposes with 200" do
      get :monitored_traders
      should respond_with 200
    end
    
    it "returns all monitored traders" do
      get :monitored_traders
      traders = JSON.parse(response.body)

      expect(traders.length).to eq 3
      traders.each do |trader|
        expect(trader['is_monitored']).to be true
      end
    end
    
  end
end
