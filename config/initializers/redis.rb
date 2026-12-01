# Redis client used across the app (e.g., for caching)
require "redis"

Redis.current = Redis.new(url: ENV.fetch("REDIS_URL") { "redis://localhost:6379/1" })