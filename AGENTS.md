# AGENTS.md

Repository-wide instructions for AI coding agents working on Octoshell. Read this file before changing code. Personal/local instructions may add workflow preferences, but must not override the architecture, safety, or definition-of-done rules below.

## Project shape

- Octoshell is a Ruby on Rails 8 application for HPC access management.
- The main app owns `User`, authentication, the base layout, and shared infrastructure.
- Domain features live in mountable engines under `engines/*` (`core`, `face`, `pack`, `support`, ...). Put models, controllers, views, services, and specs in the relevant engine.
- UI uses Slim, Bootstrap 5, and jQuery. PostgreSQL is the database; Sidekiq handles background jobs.
- Supported locales are `ru` (default) and `en`.

## Code placement

- Prefer model-level code over controller-level code. Keep controllers thin: strong params, authorization, and orchestration only.
- Business rules and multi-step operations belong in models or service objects. Existing services live in `engines/<engine>/app/services/<engine>/`.
- Do not put business logic in views or helpers; helpers are for presentation only.
- Each file should stay under 300 lines. Exceptions are allowed. Do not refactor existing files solely to satisfy this limit; the rule applies primarily to new features.
- Engine controllers should inherit from the engine's `ApplicationController`, which inherits from `::ApplicationController`; admin controllers use the engine's `admin` namespace.

## Environment and safety

- If the project is opened inside the provided Docker image or devcontainer, you may run any commands needed for development, tests, linting, and debugging without extra approval.
- Destructive operations still require explicit confirmation: `db:drop`, `db:reset` outside the test environment, deleting files or data, `git push`, force-push, and deploy commands.
- The container has no production data unless the task explicitly provides it. Do not assume access to production records or credentials.
- Do not add secrets or production credentials to the repository.

## Tests

- RSpec is the test framework. Every new feature and every bug fix must include tests.
- Root specs live in `spec/`; engine specs live in `engines/<engine>/spec/`.
- Use existing factories and helpers. Prefer model/service specs for business rules and request/feature specs for UI CRUD.
- Run targeted specs while working, for example `bundle exec rspec engines/core/spec/models/<file>_spec.rb`, then run the related suite before finishing.

## Database migrations

- Create engine migrations inside the engine: `engines/<engine>/db/migrate`.
- Copy only that engine's migrations into the main app: `bundle exec rails <engine>:install:migrations`.
- Apply them: `bundle exec rails db:migrate`.
- Never run global `bundle exec rake railties:install:migrations` without `FROM`: `cloud_computing` already exposes its migrations through an `append_migrations` initializer, so a global install creates duplicate pending migrations in `db/migrate`.
- For `cloud_computing`, do not install migrations; run `bundle exec rails db:migrate`.
- `./after_change.sh` is a shortcut that installs migrations for all engines except `cloud_computing` and then runs `db:migrate`.

## New features and UI

- New features must work on a fresh system, including a completely empty database without seeds. Do not depend on seeds, reference data, records created in production, or a populated development database. If a feature needs defaults/reference data, create them in a migration or lazily on first use, and handle the empty state in the UI.
- Every new persisted record must be manageable through the web UI: create, update, and delete, unless deletion contradicts the task.
- Add the full slice: routes, controller actions, Slim views, authorization, menu entries, and locales.

## Localization and frontend

- All user-visible static text must go through `I18n.t`; provide both `ru` and `en` translations.
- Translated database fields use Traco. Do not hardcode user-visible text in Slim templates.
- Use Slim for views; Bootstrap 5 and jQuery are available.

## Quality and conventions

- Use Conventional Commits: `type(scope): description`, where `scope` is the engine name or `base`.
- Run RuboCop on changed Ruby files.
- After model changes, run the project's `annotate` command for the affected engine.
- When locales change, run `i18n-tasks health` and fix reported issues.

## Definition of done

- Tests for the new behavior pass.
- Migrations install and apply correctly for the affected engine.
- `ru` and `en` locales are updated.
- The web UI supports the required CRUD on a completely empty database without seeds.
- No unrelated files are changed.
