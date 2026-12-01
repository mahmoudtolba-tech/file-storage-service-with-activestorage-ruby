# ---- Build Stage ----
FROM ruby:3.2-alpine AS builder

# Install system dependencies
RUN apk add --no-cache \
    build-base \
    libpq-dev \
    nodejs \
    yarn \
    tzdata \
    git

# Set working directory
WORKDIR /app

# Install bundler
ENV BUNDLE_PATH=/gems
ENV BUNDLE_WITHOUT="development test"
RUN gem install bundler:2.4.22

# Copy Gemfiles and install gems
COPY Gemfile Gemfile.lock ./
RUN bundle config set deployment 'true' && \
    bundle config set without 'development test' && \
    bundle install --jobs 4 --retry 3

# ---- Release Stage ----
FROM ruby:3.2-alpine

# Install runtime dependencies
RUN apk add --no-cache \
    libpq \
    nodejs \
    tzdata

WORKDIR /app

# Copy gems from builder
COPY --from=builder /gems /usr/local/bundle

# Copy application code
COPY . .

# Precompile assets (if any)
RUN bundle exec rails assets:precompile RAILS_ENV=production

EXPOSE 3000
CMD ["bundle", "exec", "puma", "-C", "config/puma.rb"]