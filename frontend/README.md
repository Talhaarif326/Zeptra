# Zeptra Flutter Frontend

Zeptra's mobile and desktop frontend is built with Flutter and Dart. It uses a
feature-oriented structure with BLoC state management, Dio/Retrofit API
services, GetIt dependency injection, and Freezed/JSON generated models.

The app provides a splash screen, tour browsing, tour details and sorting,
guest and demo account screens, account registration, and a bottom navigation
shell. The current login flow is a local demo and does not authenticate against
the Node.js API.

## Contents

- [Features](#features)
- [Requirements](#requirements)
- [Setup](#setup)
- [Environment configuration](#environment-configuration)
- [Run the app](#run-the-app)
- [Development commands](#development-commands)
- [Project structure](#project-structure)
- [Architecture](#architecture)
- [API integration](#api-integration)
- [Current implementation status](#current-implementation-status)
- [Platform notes](#platform-notes)
- [Troubleshooting](#troubleshooting)

## Features

- Splash route with secure-storage authentication-state check
- Tour catalog loaded from the Zeptra API
- Sorting and client-side search widgets
- Tour detail view backed by the selected API result
- Tour creation bottom sheet
- Profile screen for guest and signed-in demo states
- Registration form with validation and live API submission
- Material 3 theme and named application routes
- Generated API, immutable model, and BLoC code

## Requirements

- Flutter SDK `3.44.4` or newer
- Dart SDK `3.12.2` or newer
- Android Studio or Xcode for platform-specific development
- A running Zeptra backend for tour and registration data
- MongoDB configured for the backend

This repository was verified with Flutter `3.44.4` and Dart `3.12.2`.

## Setup

From the repository root:

```bash
cd frontend
flutter pub get
```

Create `frontend/.env`:

```dotenv
BASE_URL=http://localhost:8000/api/v1
JWT_TOKEN=
```

Keep `.env` private. It is ignored by Git and must not contain production
credentials or a real JWT committed to source control.

Start the backend first if you need live API data:

```bash
cd ../backend
npm ci
npm start
```

Backend setup and environment variables are documented in
[../backend/README.md](../backend/README.md). The API base URL must include
the `/api/v1` prefix.

## Environment configuration

| Variable    | Purpose                                                         |
| ----------- | --------------------------------------------------------------- |
| `BASE_URL`  | Dio/Retrofit API base URL, including the versioned API prefix   |
| `JWT_TOKEN` | Optional bearer token read by the shared Dio request interceptor|

`main.dart` loads `frontend/.env` before dependency registration and
`runApp()`. The file is also declared as a Flutter asset in `pubspec.yaml`.

For Android emulators, `localhost` refers to the emulator itself rather than
the host machine. Use `http://10.0.2.2:8000/api/v1` instead. For iOS
simulators, `http://localhost:8000/api/v1` normally refers to the host
machine. Physical devices require an address reachable on the local network,
not `localhost`.

## Run the app

List available devices:

```bash
flutter devices
```

Run on a selected device:

```bash
flutter run -d <device-id>
```

Run on common platforms:

```bash
# macOS
flutter run -d macos

# iOS simulator
flutter run -d ios

# Android emulator
flutter run -d emulator-5554

# Chrome
flutter run -d chrome

# Windows
flutter run -d windows

# Linux
flutter run -d linux
```

The splash route waits briefly, checks secure storage for an access token,
and then opens the overview route. The overview contains Home and Profile tabs.

## Development commands

Run all commands from `frontend/`.

| Command                                      | Purpose                                      |
| -------------------------------------------- | -------------------------------------------- |
| `flutter pub get`                            | Resolve dependencies                         |
| `flutter pub upgrade`                        | Upgrade dependencies within constraints      |
| `dart run build_runner build --delete-conflicting-outputs` | Rebuild generated Dart sources |
| `dart run build_runner watch --delete-conflicting-outputs` | Watch and rebuild generated sources |
| `flutter analyze`                            | Run the configured Dart analyzer             |
| `flutter test`                               | Run Flutter tests                            |
| `flutter format lib test`                   | Format source and test files                 |
| `flutter clean && flutter pub get`          | Clear generated build state and reinstall    |
| `flutter build apk --debug`                  | Build a debug Android APK                    |
| `flutter build ios --debug`                  | Build an iOS debug product                   |
| `flutter build web`                          | Build the web application                    |

Generated `.g.dart` and `.freezed.dart` files are checked into the project.
Run Build Runner after changing Freezed classes, JSON models, or Retrofit
service definitions.

No test directory is currently present. Add focused widget and BLoC tests under
`test/` as features are completed.

## Project structure

```text
frontend/
├── assets/
│   ├── images/splash.jpg          # Splash-screen artwork
│   ├── img/tours/                 # Local tour assets
│   └── sample_data.json           # Bundled sample data
├── lib/
│   ├── main.dart                  # Dotenv loading, DI setup, app theme, routes
│   ├── core/
│   │   ├── constants/             # Environment-backed constants
│   │   ├── di/                    # GetIt registrations
│   │   ├── network/               # Dio, API result, and safe-call handling
│   │   ├── routing/               # Named route definitions
│   │   ├── storage/               # Secure token storage
│   │   └── theme/                 # Colors, text/theme, spacing
│   └── features/
│       ├── auth/                  # Login and signup UI, BLoCs, data, and domain
│       ├── overview/              # Bottom-navigation shell
│       ├── profile/               # Guest and demo profile screens
│       ├── splash/                # Splash BLoC and screen
│       └── tours/                 # Tour API, models, repository, and UI
├── android/                       # Android host project
├── ios/                           # iOS host project
├── web/                           # Web host project
├── macos/                         # macOS host project
├── windows/                       # Windows host project
├── linux/                         # Linux host project
├── pubspec.yaml                   # Dependencies and assets
└── analysis_options.yaml          # Flutter lints
```

## Architecture

The application follows a simplified clean-feature layout:

```text
Presentation (screens and BLoCs)
          |
          v
Domain (entities and repository contracts)
          |
          v
Data (Retrofit sources, models, mappers, repository implementations)
          |
          v
Dio / Flutter secure storage / assets
```

- **BLoC** owns asynchronous UI state and user events.
- **Freezed** provides immutable event, state, entity, and API model helpers.
- **Retrofit** declares HTTP routes and generates service implementations.
- **Dio** configures timeouts, JSON headers, and bearer-token request injection.
- **GetIt** creates shared infrastructure and feature dependencies.
- **Dartz-style API results** separate success and failure values in repository
  and safe-call helpers.
- **Flutter secure storage** stores the access token created by signup.

## API integration

The generated services currently expose:

| Feature     | Method | Path             | Purpose                    |
| ----------- | ------ | ---------------- | -------------------------- |
| Tours       | `GET`  | `/tours`         | Fetch and optionally sort  |
| Registration | `POST` | `/users/signup`  | Create a backend account   |

The signup repository writes the response token to Flutter secure storage. The
shared Dio interceptor separately reads `JWT_TOKEN` from `frontend/.env`, so
the secure-storage token and the dotenv bearer token are currently not
connected. The tour catalog endpoint itself is protected in the backend, so
configure or finish authentication before relying on live tour reads.

The API response models expect backend envelopes containing `status`, `data`,
and, for signup, `token`. API-safe calls convert transport and parsing failures
into repository-level `ApiResult` failures.

## Current implementation status

- Tour retrieval is live and connected through the Dio/Retrofit/repository path.
- Account registration is live and stores a returned token in secure storage.
- The login screen accepts only `user@example.com` with `password123`.
- Login compares the credentials locally and does not call `/users/login`.
- Splash authentication reads secure storage; it does not validate the token
  with the backend.
- Profile editing actions are placeholders.
- Tour creation UI is present, but the Retrofit tour service currently exposes
  only a read operation.
- Search and sorting widgets update the UI flow, and details open from the
  selected loaded tour.
- The Flutter app is cross-platform, but backend URL configuration and
  authentication behavior may differ by platform.

## Platform notes

### Android

Cleartext HTTP is generally not allowed for production builds. Android can use
`http://10.0.2.2:8000` from an emulator for local development; add a network
security configuration or use HTTPS for production.

### iOS

Production HTTP URLs require App Transport Security configuration or HTTPS.
Use the iOS simulator's host-reachable localhost URL or a LAN/hosted HTTPS URL
for real devices.

### Web

The browser must be able to reach the API host, and the backend must allow the
frontend origin through CORS. HTTPS is recommended outside local development.

### Desktop

macOS, Windows, and Linux host projects are included. macOS and iOS network
permissions may require App Sandbox entitlements or App Transport Security
configuration for local HTTP connections.

## Troubleshooting

**Missing `.env` or `Could not find an option named dotenv`:**
Create `frontend/.env` with `BASE_URL` and keep it as a Flutter asset.

**No tour data:**
Confirm the backend is running, MongoDB is connected, `BASE_URL` is correct,
and your device can reach the host address.

**Android cannot reach the backend:**
Use `http://10.0.2.2:8000/api/v1` in `BASE_URL` from an Android emulator.

**iOS or macOS blocks HTTP:**
Use HTTPS or add the required local-development transport-security settings.

**Authentication or 401 responses:**
Set a valid JWT only in the appropriate runtime configuration and complete
secure-token-to-Dio interceptor integration. Do not commit real tokens.

**Build Runner reports conflicting generated files:**
Run:

```bash
dart run build_runner build --delete-conflicting-outputs
```

**Stale platform/build output:**

```bash
flutter clean
flutter pub get
flutter run
```
