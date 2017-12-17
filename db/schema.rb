# encoding: UTF-8
# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# Note that this schema.rb definition is the authoritative source for your
# database schema. If you need to create the application database on another
# system, you should be using db:schema:load, not running all the migrations
# from scratch. The latter is a flawed and unsustainable approach (the more migrations
# you'll amass, the slower it'll run and the greater likelihood for issues).
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema.define(version: 20171217083416) do

  create_table "trader_statistics", force: :cascade do |t|
    t.integer  "trader_id",                             limit: 4
    t.date     "in_date"
    t.integer  "risk_score",                            limit: 4,  default: 0
    t.float    "trades_per_week",                       limit: 53, default: 0.0
    t.float    "max_daily_drawdown",                    limit: 53, default: 0.0
    t.float    "max_weekly_drawdown",                   limit: 53, default: 0.0
    t.float    "max_yearly_drawdown",                   limit: 53, default: 0.0
    t.float    "avarage_holding_days",                  limit: 53, default: 0.0
    t.float    "profitable_week_percent",               limit: 53, default: 0.0
    t.datetime "created_at",                                                     null: false
    t.datetime "updated_at",                                                     null: false
    t.float    "last_12_months_profit_in_percent",      limit: 24, default: 0.0
    t.integer  "total_trades",                          limit: 4,  default: 0
    t.float    "profitable_trades_in_percent",          limit: 24
    t.float    "avarage_profit_per_trade_in_percent",   limit: 24
    t.float    "avarage_loss_per_trade_in_percent",     limit: 24
    t.float    "trades_in_stocks_in_percent",           limit: 24
    t.float    "trades_in_cryptos_in_percent",          limit: 24
    t.float    "trades_in_currencies_in_percent",       limit: 24
    t.float    "trades_in_commodities_in_percent",      limit: 24
    t.float    "trades_in_indices_in_percent",          limit: 24
    t.float    "trades_in_people_in_percent",           limit: 24
    t.float    "trades_in_etfs_in_percent",             limit: 24
    t.date     "active_since"
    t.float    "avg_profit_per_trade_among_all_trades", limit: 24
    t.float    "profit_potential_score",                limit: 24
    t.integer  "number_of_copiers",                     limit: 4,  default: 0
  end

  create_table "trader_values", force: :cascade do |t|
    t.integer  "trader_id",  limit: 4
    t.date     "in_date"
    t.decimal  "the_value",            precision: 10, scale: 2
    t.datetime "updated_at"
    t.decimal  "profit",               precision: 10
  end

  create_table "traders", force: :cascade do |t|
    t.string   "nickname",                limit: 255
    t.datetime "created_at",                                           null: false
    t.datetime "updated_at",                                           null: false
    t.integer  "risk_score",              limit: 4,   default: 0
    t.float    "trades_per_week",         limit: 53,  default: 0.0
    t.float    "max_daily_drawdown",      limit: 53,  default: 0.0
    t.float    "max_weekly_drawdown",     limit: 53,  default: 0.0
    t.float    "max_yearly_drawdown",     limit: 53,  default: 0.0
    t.float    "avarage_holding_days",    limit: 53,  default: 0.0
    t.float    "profitable_week_percent", limit: 53,  default: 0.0
    t.string   "performance_group",       limit: 255
    t.boolean  "is_monitored",                        default: false
    t.string   "monitored_performance",   limit: 255, default: "good"
  end

end
