# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Tiny is a Rails 8.1.2 application using Ruby 3.4.8, PostgreSQL, and Hotwire (Turbo + Stimulus). Frontend uses Tailwind CSS v4 with Bun as the JS bundler and Propshaft as the asset pipeline.

## Common Commands

### Development

```bash
bin/setup          # Full dev environment setup (DB + dependencies)
bin/dev            # Start dev server (Rails + JS watch + CSS watch via foreman)
```

### Testing

```bash
bin/rails test                        # Run all unit/integration tests
bin/rails test test/models/foo_test.rb # Run a single test file
bin/rails test test/models/foo_test.rb:10  # Run a single test by line number
bin/rails test:system                 # Run system/browser tests (Capybara + Selenium)
```

### Linting & Security

```bash
bin/rubocop        # Ruby linting (Omakase style)
bin/brakeman       # Static security analysis
bin/bundler-audit  # Check for vulnerable gems
bin/ci             # Run full CI pipeline locally
```

### Database

```bash
bin/rails db:prepare   # Create, migrate, and seed
bin/rails db:migrate   # Run pending migrations
```

## Architecture

- **Background Jobs**: Solid Queue (can run in-process with Puma via `SOLID_QUEUE_IN_PUMA=1` or as a separate process)
- **Caching**: Solid Cache (backed by a separate PostgreSQL database in production)
- **WebSockets**: Action Cable with Solid Cable adapter
- **Deployment**: Kamal with Docker multi-stage builds; Thruster for HTTP caching/compression
- **JS Controllers**: `app/javascript/controllers/` (Stimulus)
- **CSS**: Tailwind CSS compiled via `@tailwindcss/cli` into `app/assets/builds/`

## Conventions

- **Use Rails generators and commands** over manually creating files whenever possible.
- **Always run tests** (`bin/rails test`) after making changes — don't wait to be asked.
- **Ruby style**: `rubocop-rails-omakase` — run `bin/rubocop` before committing.
- **Commits**: [Conventional Commits](https://www.conventionalcommits.org/) — `<type>(<scope>): <description>`. Types: `feat`, `fix`, `docs`, `style`, `refactor`, `test`, `chore`, `ci`, `perf`, `build`.
