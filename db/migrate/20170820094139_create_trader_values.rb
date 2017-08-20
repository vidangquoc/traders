class CreateTraderValues < ActiveRecord::Migration
  def change
    create_table :trader_values do |t|
      t.integer :trader_id
      t.date :in_date
      t.decimal :the_value, precision: 10, scale: 2
    end
  end
end
