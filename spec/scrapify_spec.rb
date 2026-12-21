require 'spec_helper'
require 'test_models'

RSpec.describe Scrapify do
  it_should_behave_like "Scrapify", ::Pizza
end
