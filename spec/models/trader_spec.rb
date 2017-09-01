require 'rails_helper'

RSpec.describe Trader, type: :model do
  it { is_expected.to validate_presence_of(:nickname) }
  it { is_expected.to validate_uniqueness_of(:nickname).case_insensitive }
  it { is_expected.to validate_numericality_of(:risk_score).allow_nil }
  it { is_expected.to validate_inclusion_of(:performance_group).in_array( Trader::PERFORMANCE_GROUPS.keys ).allow_nil }
end
