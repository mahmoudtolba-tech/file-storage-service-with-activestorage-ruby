# FileStorage Service

A production‑ready Ruby on Rails service that provides file upload and download capabilities using **ActiveStorage**. The project follows clean architecture principles with a repository pattern, service layer, and dependency injection.

## Features

- Upload arbitrary files (images, PDFs, etc.) via a JSON API.
- Secure, time‑limited download URLs.
- PostgreSQL persistence.
- Redis for caching / background job support (future).
- Dockerised development environment.
- Full test suite with RSpec.
- Linting with RuboCop.

## Architecture Overview