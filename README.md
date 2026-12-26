# Aaspaas

A local marketplace that helps people discover nearby shops, products, offers and service
providers. The first launch area is Sangamner; service areas are meant to be configurable.

This repository currently holds the project foundation only. No business features exist yet.

## Architecture

| Project     | Path             | Purpose                                                 |
| ----------- | ---------------- | ------------------------------------------------------- |
| `mobile`    | `apps/mobile`    | Flutter app for both customers and shop owners          |
| `admin-web` | `apps/admin-web` | React web app for administrators                        |
| `backend`   | `apps/backend`   | NestJS REST API shared by both clients, under `/api/v1` |

One shared PostgreSQL database will be configured in a later story. See
[docs/architecture/overview.md](docs/architecture/overview.md) and
[docs/decisions](docs/decisions).

## Technology stack

| Area      | Technology                                              |
| --------- | ------------------------------------------------------- |
| Monorepo  | Nx 24.2.1, pnpm 11.18.0                                 |
| Runtime   | Node.js 24.13.1                                         |
| Mobile    | Flutter 3.50.4, Dart 3.14.4                             |
| Admin web | React 19, Vite 8, TypeScript 6.0                        |
| Backend   | NestJS 12, TypeScript 6.0                               |
| Quality   | ESLint 10, Prettier 3, `dart format`, `flutter analyze` |
| Tests     | Vitest (admin), Jest (backend), `flutter test`          |
| CI        | GitHub Actions                                          |

## Prerequisites

1. [Git](https://git-scm.com/)
2. [Node.js](https://nodejs.org/) 24.13.1 (see `.nvmrc`)
3. pnpm 11.18.0: `npm install -g pnpm@11.18.0`
4. [Flutter SDK](https://docs.flutter.dev/get-started/install) 3.50.4, with its `bin` folder on `PATH`
5. [Android Studio](https://developer.android.com/studio), opened once so its setup wizard installs
   the Android SDK. In **SDK Manager > SDK Tools** also install **Android SDK Command-line Tools**,
   then run `flutter doctor --android-licenses`
6. For iOS builds only: macOS with Xcode

Check the mobile setup with `flutter doctor`.

## Folder structure

```text
apps/
  mobile/              Flutter app
  admin-web/           React admin
  backend/             NestJS API
packages/
  shared-types/        TypeScript API types (backend and admin)
  shared-validation/   Shared validation rules (placeholder)
  eslint-config/       Shared ESLint configuration
docs/
  architecture/
  decisions/
tools/                 Repository scripts
.github/workflows/     CI
```

## Install

```sh
pnpm install
cd apps/mobile
flutter pub get
```

All commands below run from the repository root.

## Run

### Mobile

Turn on **Developer options > USB debugging** on an Android phone, connect it by USB, accept the
prompt on the phone, then:

```sh
flutter devices
pnpm dev:mobile
```

For hot reload, run `flutter run --dart-define-from-file=config/development.json` inside `apps/mobile`
in an interactive terminal. Structure and settings: [apps/mobile/README.md](apps/mobile/README.md).

### Admin web

```sh
pnpm dev:admin      # http://localhost:4200
```

### Backend

```sh
pnpm dev:backend    # http://localhost:3000/api/v1/health
```

## Build

```sh
pnpm build                  # all projects
pnpm nx build admin-web     # apps/admin-web/dist
pnpm nx build backend       # apps/backend/dist
pnpm nx build mobile        # release APK, signed with the debug key
pnpm nx build mobile -c debug
```

## Lint and formatting

```sh
pnpm lint           # ESLint for Node projects, flutter analyze for mobile
pnpm format         # Prettier and dart format
pnpm format:check
pnpm typecheck
```

## Test

```sh
pnpm test
pnpm nx test backend
```

## Nx commands

```sh
pnpm nx show projects
pnpm nx show project mobile
pnpm nx run-many -t lint test build
pnpm nx affected -t test
pnpm nx graph
pnpm nx sync               # after adding a dependency between TypeScript projects
```

## Environment configuration

Copy `apps/backend/.env.example` to `apps/backend/.env` and adjust values. Nx loads it when running
backend tasks. `PORT` (default `3000`) is the only setting so far.

`.env` files are ignored by Git. Never commit secrets. Variables exposed to the admin web must start
with `VITE_` and are visible to anyone who opens the site, so they must never hold secrets.

## Contributing

- Branch from `main`, for example `chore/story-001-monorepo-setup`, and open a pull request.
- Inspect and reuse existing code before adding new code.
- Do not upgrade dependencies or framework versions as part of unrelated work.
- Update `docs/decisions` when an architectural decision changes.
