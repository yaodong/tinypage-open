# README

## Environment variables

### Required (production)

- `SECRET_KEY_BASE`: Rails secret used for signing/encryption in production.
- `TINY_DATABASE_PASSWORD`: database password used by `config/database.yml` production config (not needed if you use `DATABASE_URL`).
- `DEVISE_MAILER_SENDER`: sender address for Devise emails.
