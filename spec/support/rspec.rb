RSpec.configure do |config|
  config.use_transactional_fixtures = true
  config.infer_base_class_for_anonymous_controllers = false
  config.infer_spec_type_from_file_location!
  # config.treat_symbols_as_metadata_keys_with_true_values = true  # Deprecated in RSpec 3.x, now default behavior
  config.run_all_when_everything_filtered = true
  config.filter_run focus: true
  config.order = 'random'

  # Enable compatibility mode to support both old and new RSpec syntax
  config.expect_with :rspec do |expectations|
    expectations.syntax = [:should, :expect]
  end

  config.mock_with :rspec do |mocks|
    mocks.syntax = [:should, :expect]
  end
end
