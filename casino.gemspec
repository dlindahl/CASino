# -*- encoding: utf-8 -*-
$:.push File.expand_path('lib', __dir__)
require 'casino/version'

Gem::Specification.new do |s|
  s.name        = 'casino'
  s.version     = CASino::VERSION
  s.authors     = ['Nils Caspar', 'Raffael Schmid', 'Samuel Sieg']
  s.email       = ['ncaspar@me.com', 'raffael@yux.ch', 'samuel.sieg@me.com']
  s.homepage    = 'http://rbcas.org/'
  s.license     = 'MIT'
  s.summary     = 'A simple CAS server written in Ruby using the Rails framework.'
  s.description = 'CASino is a simple CAS (Central Authentication Service) server.'

  s.files         = `git ls-files`.split("\n")
  s.test_files    = `git ls-files -- {test,spec,features}/*`.split("\n")
  s.executables   = `git ls-files -- bin/*`.split("\n").map{ |f| File.basename(f) }
  s.require_paths = ['lib']

  sign_file = File.expand_path '~/.gem/casino-private_key.pem'
  if File.exist?(sign_file)
    s.signing_key = sign_file
    s.cert_chain  = ['casino-public_cert.pem']
  end

  s.required_ruby_version = '>= 2.7.0'

  s.add_development_dependency 'capybara', '~> 2.18'
  s.add_development_dependency 'rake', '~> 12.0'
  s.add_development_dependency 'rspec', '~> 3.9'
  s.add_development_dependency 'rspec-rails', '~> 3.9'
  s.add_development_dependency 'rspec-its', '~> 1.3'
  s.add_development_dependency 'sqlite3', '~> 1.3.13'
  s.add_development_dependency 'factory_bot', '~> 4.11'
  s.add_development_dependency 'webmock', '~> 3.8'
  s.add_development_dependency 'simplecov', '~> 0.18'
  s.add_development_dependency 'rubocop', '~> 1.72'
  s.add_development_dependency 'rubocop-rspec'
  s.add_development_dependency 'rubocop-factory_bot'
  s.add_development_dependency 'sassc', '~> 2.0', '< 2.2'
  s.add_development_dependency 'ffi', '~> 1.15', '< 1.17'

  s.add_runtime_dependency 'rails', '~> 4.2.11'
  s.add_runtime_dependency 'jquery-rails', '~> 4.3'
  s.add_runtime_dependency 'http_accept_language', '~> 2.1'
  s.add_runtime_dependency 'addressable', '~> 2.7'
  s.add_runtime_dependency 'terminal-table', '>= 1.8', '< 4.0'
  s.add_runtime_dependency 'useragent', '~> 0.16'
  s.add_runtime_dependency 'faraday', '~> 0.17'
  s.add_runtime_dependency 'rotp', '~> 4.0'
end
