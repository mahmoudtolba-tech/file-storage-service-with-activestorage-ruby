require "active_support/core_ext/integer/time"

Rails.application.configure do
  config.cache_classes = true
  config.eager_load = true

  config.consider_all_requests_local = false

  config.public_file_server.enabled = ENV['RAILS_SERVE_STATIC_FILES'].present?

  config.active_storage.service = :local # Change to :amazon / :google in prod if needed

  config.log_level = :info
  config.log_tags = [:request_id]

  config.force_ssl = true

  config.i18n.fallbacks = true

  config.active_record.dump_schema_after_migration = false
end