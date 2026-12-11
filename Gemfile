# frozen_string_literal: true

source 'https://rubygems.org'
# The Spree base image decides the patch version (see Dockerfile).
ruby '~> 4.0.0'

# Load .env for SPREE_PATH (dotenv-rails only loads at Rails boot, not during bundle)
env_file = File.expand_path('.env', __dir__)
if File.exist?(env_file)
  File.readlines(env_file).each do |line|
    line = line.strip
    next if line.empty? || line.start_with?('#')

    key, value = line.split('=', 2)
    ENV[key] = value if key && value && !ENV.key?(key)
  end
end

# Rails must load before Propshaft (its railtie only registers once Rails is
# present), and Propshaft before the Spree gems.
gem 'rails', '~> 8.1.2'
gem 'propshaft'

# Spree Commerce
spree_path = ENV.fetch('SPREE_PATH', nil)

if spree_path
  # Bundler's default path glob stops two levels deep; the extra level
  # reaches provider gems under spree/providers/*.
  path "#{spree_path}/spree", glob: '{,*,*/*,*/*/*}.gemspec' do
    gem 'spree'
    gem 'spree_core'
    gem 'spree_api'
    gem 'spree_adyen'
    gem 'spree_avalara'
    gem 'spree_dashboard'
    gem 'spree_easypost'
    gem 'spree_emails'
    gem 'spree_meilisearch'
    gem 'spree_paypal_checkout'
    gem 'spree_stripe'
    gem 'spree_opentelemetry'
    gem 'spree_mcp'
  end
else
  spree_version = '~> 6.0'
  gem 'spree', spree_version
  gem 'spree_emails', spree_version
  gem 'spree_adyen', spree_version
  gem 'spree_avalara', spree_version
  gem 'spree_dashboard', spree_version
  gem 'spree_easypost', spree_version
  gem 'spree_meilisearch', spree_version
  gem 'spree_paypal_checkout', spree_version
  gem 'spree_stripe', spree_version
  gem 'spree_opentelemetry', spree_version
  gem 'spree_mcp', spree_version
end

# Rails & Infrastructure
gem 'aws-sdk-s3', require: false
gem 'bootsnap', require: false
# Resolves the visitor's IP behind Cloudflare (which also fronts Render), so
# per-IP rate limits count the visitor rather than a Cloudflare edge server.
gem 'cloudflare-rails'
gem 'image_processing'
gem 'lograge'
gem 'pg', '~> 1.1'
gem 'puma', '>= 5.0'
gem 'sentry-rails'
gem 'sentry-ruby'
# The Solid stack: jobs, cache, and Action Cable in Postgres — no extra
# service to run.
gem 'solid_cable'
gem 'solid_cache'
gem 'solid_queue'
# Job dashboard at /jobs
gem 'mission_control-jobs'
gem 'rack-cors'
gem 'thruster', require: false

# Windows does not include zoneinfo files, so bundle the tzinfo-data gem
gem 'tzinfo-data', platforms: %i[windows jruby]

group :development, :test do
  gem 'brakeman', require: false
  gem 'bundler-audit', require: false
  gem 'debug', platforms: %i[mri windows], require: 'debug/prelude'
  gem 'dotenv-rails'
  gem 'rubocop-rails-omakase', require: false
  gem 'simplecov-cobertura'
  gem 'spree_dev_tools', '>= 1.0.0.beta1'
end

group :development do
  gem 'web-console'
end
