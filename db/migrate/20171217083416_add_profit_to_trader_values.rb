class AddProfitToTraderValues < ActiveRecord::Migration
  def change
    add_column :trader_values, :profit, :decimal
  end
end
