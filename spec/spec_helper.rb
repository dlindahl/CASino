# This file is copied to spec/ when you run 'rails generate rspec:install'
ENV["RAILS_ENV"] ||= 'test'

# Compatibility fix for Rails 4.2 with Ruby 2.7+
# Must be applied before Rails loads
if RUBY_VERSION >= '2.7.0'
  require 'bigdecimal'
  BigDecimal.class_eval do
    def self.new(*args, **kwargs)
      BigDecimal(*args, **kwargs)
    end
  end
end

# Coveralls is optional (CI only)
begin
  require 'coveralls'
  Coveralls.wear!
  SimpleCov.formatter = Coveralls::SimpleCov::Formatter
rescue LoadError
  # Coveralls not available, using SimpleCov only
  require 'simplecov'
end

SimpleCov.start do
  add_filter '/spec'
end

require File.expand_path('../dummy/config/environment.rb',  __FILE__)
require 'rspec/rails'
# require 'rspec/autorun'  # Deprecated when running via rspec command
require 'rspec/its'
require 'webmock/rspec'

require 'capybara/rails'

# Fix ActionDispatch::Response Mutex initialization issue with Ruby 2.7+
# Rails 4.2 recycles response objects in tests, but Ruby 2.7+ doesn't allow
# re-initializing mutexes. Instead of patching, we disable recycling entirely.
if RUBY_VERSION >= '2.7.0'
  ActionController::TestResponse.class_eval do
    def recycle!
      # No-op: Don't recycle response objects to avoid re-initializing mutexes
      # This is less efficient but avoids Ruby 2.7+ compatibility issues
    end
  end
end

ENGINE_RAILS_ROOT = File.join(File.dirname(__FILE__), '../')

# Requires supporting ruby files with custom matchers and macros, etc,
# in spec/support/ and its subdirectories.
Dir[File.join(ENGINE_RAILS_ROOT, 'spec/support/**/*.rb')].each {|f| require f }
