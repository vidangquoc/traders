class Trader < ActiveRecord::Base
  validates :nickname, {
    :presence => true,
    :uniqueness => {:case_sensitive => false}
  }
end
