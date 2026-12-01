require_relative "boot"

require "rails/all"

# Require the gems listed in Gemfile, including any gems
# you've limited to :test, :development, or :production.
Bundler.require(*Rails.groups)

module FileStorageService
  class Application < Rails::Application
    config.load_defaults 7.1

    # Use PostgreSQL connection pooling
    config.active_record.database_selector = { delay: 2.seconds }
    config.active_record.database_resolver = ActiveRecord::Middleware::DatabaseSelector::Resolver
    config.active_record.database_resolver_context = ActiveRecord::Middleware::DatabaseSelector::Resolver::Session

    # Enable ActiveStorage
    config.active_storage.service = :local

    # Use Redis for caching (future background jobs)
    config.cache_store = :redis_cache_store, { url: ENV.fetch("REDIS_URL") { "redis://localhost:6379/1" } }

    # Logging format
    config.log_formatter = ::Logger::Formatter.new
    config.log_tags = [:request_id]

    # Load custom directories
    config.autoload_paths << Rails.root.join("app", "repositories")
    config.autoload_paths << Rails.root.join("app", "services")
  end
end