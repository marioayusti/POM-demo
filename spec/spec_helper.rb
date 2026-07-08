# frozen_string_literal: true

require 'capybara/rspec'
require 'site_prism'

# Load top-level helper modules first; page objects under support/pages/**
# include them and therefore must come second.
Dir[File.join(__dir__, 'support', '*.rb')].each { |file| require file }
Dir[File.join(__dir__, 'support', 'pages', '**', '*.rb')].each { |file| require file }

Capybara.app_host = ENV.fetch('APP_HOST', 'http://localhost:3000')

RSpec.configure do |config|
  config.expect_with :rspec do |expectations|
    expectations.include_chain_clauses_in_custom_matcher_descriptions = true
  end
end
