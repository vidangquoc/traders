require 'rails_helper'

RSpec.describe TraderValue, type: :model do
  it { is_expected.to validate_presence_of(:trader_id) }
  it { is_expected.to validate_uniqueness_of(:trader_id).scoped_to(:in_date) }
  it { is_expected.to validate_presence_of(:in_date) }
  it { is_expected.to validate_presence_of(:the_value) }
  it { is_expected.to validate_presence_of(:profit) }
end
