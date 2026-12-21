require 'bundler/setup'
require 'webmock/rspec'

require 'scrapify'
Dir[File.expand_path('shared/*.rb', __dir__)].sort.each { |f| require f }

RSpec.configure do |config|
  config.mock_with :mocha
  config.expect_with :rspec do |expectations|
    expectations.syntax = :expect
  end
end
