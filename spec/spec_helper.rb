# frozen_string_literal: true

# capybara master references URI in capybara/session/config.rb without requiring it.
require "uri"
require "capybara/wait_image"
require "capybara/rspec"
require_relative "app"

Capybara.server = :puma, { Silent: true }
Capybara.app = App
Capybara.default_driver = :selenium_chrome_headless

RSpec.configure do |config|
  # Enable flags like --only-failures and --next-failure
  config.example_status_persistence_file_path = ".rspec_status"

  # Disable RSpec exposing methods globally on `Module` and `main`
  config.disable_monkey_patching!

  config.expect_with :rspec do |c|
    c.syntax = :expect
  end
end
