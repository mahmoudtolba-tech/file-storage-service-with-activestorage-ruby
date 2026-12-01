# Configure ActiveStorage variants and service URLs
Rails.application.config.active_storage.variant_processor = :mini_magick

# Ensure URLs are generated with proper host in production
Rails.application.routes.default_url_options[:host] = ENV.fetch("DEFAULT_HOST") { "localhost:3000" }