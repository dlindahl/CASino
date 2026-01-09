# Configure assets precompilation
# Add logo.png to precompile list so it's available in test environment
Rails.application.config.after_initialize do
  Rails.application.config.assets.precompile += %w(logo.png)
end
