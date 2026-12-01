source "https://rubygems.org"

ruby "3.2.2"

# Rails framework
gem "rails", "~> 7.1.0"

# Database
gem "pg", ">= 1.2", "< 2.0"

# Redis for caching / Sidekiq (future use)
gem "redis", "~> 4.8"

# ActiveStorage (included with Rails)
# Optional: image processing
gem "image_processing", "~> 1.2"

# Environment variable handling
gem "dotenv-rails", groups: [:development, :test]

# Testing
group :development, :test do
  gem "rspec-rails", "~> 6.0"
  gem "factory_bot_rails", "~> 6.2"
  gem "faker", "~> 3.2"
  gem "rubocop", require: false
  gem "rubocop-rails", require: false
end

# Production web server
gem "puma", "~> 6.0"