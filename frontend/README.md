# Zeptra Flutter Frontend

Zeptra is a Flutter application for exploring tours and managing a travel account. It connects to the Zeptra REST API for registration, login, email OTP password recovery, tour browsing and creation, and profile updates. The application uses a feature-oriented architecture with BLoC state management, typed Retrofit services, repository interfaces, and secure token storage.

The frontend lives alongside the Node.js backend in the Zeptra monorepo. See [backend/README.md](../backend/README.md) for backend setup and the full API reference.

## Contents

- [Features and stack](#features-and-stack)
- [Local setup](#local-setup)
- [Environment configuration](#environment-configuration)
- [Commands](#commands)
- [Project structure](#project-structure)
- [Application architecture](#application-architecture)
- [Startup and navigation](#startup-and-navigation)
- [Authentication and sessions](#authentication-and-sessions)
- [Password recovery](#password-recovery)
- [Tour browsing and creation](#tour-browsing-and-creation)
- [Profile management](#profile-management)
- [API integration](#api-integration)
- [Data models and mapping](#data-models-and-mapping)
- [State management and responses](#state-management-and-responses)
- [Theme and assets](#theme-and-assets)
- [Development and verification](#development-and-verification)
- [Platform builds](#platform-builds)

## Features and stack

- **Accounts:** registration and login with form validation and API-backed authentication.
- **Sessions:** JWT persistence in Flutter secure storage, bearer-token request injection, and authenticated profile loading at startup.
- **Password recovery:** email submission, a six-digit verification code, and new-password confirmation.
- **Tours:** a catalog loaded from the API, sorting by name, price, or difficulty, and a detail screen for the selected tour.
- **Tour creation:** a bottom-sheet form with tour details, starting coordinates, itinerary location fields, group size, and image references.
- **Profiles:** guest and authenticated account views, plus name and email updates.
- **Navigation:** a splash screen, named authentication routes, and an overview shell with Home and Profile tabs.
- **Presentation:** a shared Material theme, reusable form sections, loading states, and submission feedback.

| Technology | Responsibility |
| --- | --- |
| Flutter and Dart | Application widgets, routing, and platform builds |
| `flutter_bloc` and `bloc` | Event handling and presentation state |
| Dio | Shared HTTP client, timeouts, and request interceptors |
| Retrofit | Typed API declarations and generated HTTP services |
| GetIt | Dependency registration and resolution |
| Freezed | Immutable models, events, states, and result variants |
| JSON Serializable | JSON conversion for API models |
| Flutter Secure Storage | Access-token persistence |
| Flutter Dotenv | Loading the API base URL |
| Build Runner | Regeneration of Dart source files |
| Flutter Test | Repository tests and assertions |

Dependency constraints are declared in `pubspec.yaml`, and resolved versions are recorded in `pubspec.lock`.

## Local setup

### Requirements

- Flutter with a Dart SDK satisfying `^3.12.2`, as declared in `pubspec.yaml`.
- A configured Flutter target, such as an Android emulator, iOS simulator, desktop application, or browser.
- The Zeptra backend and its MongoDB connection.
- Backend SMTP configuration for password-recovery emails.

### Install dependencies

From the repository root:

```bash
cd frontend
flutter pub get
```

### Configure the API

Create `frontend/.env`:

```dotenv
BASE_URL=http://localhost:8000/api/v1
```

Choose the host address for your device using the [environment configuration](#environment-configuration) table below.

### Start the backend

In a separate terminal, configure `backend/.env` using the [backend setup guide](../backend/README.md#local-setup), then run from the repository root:

```bash
cd backend
npm ci
npm start
```

### Launch the application

From `frontend/`:

```bash
flutter devices
flutter run -d <device-id>
```

Create an account or log in. The application saves the returned token and includes it in subsequent API requests, including tour retrieval and creation.

## Environment configuration

| Variable | Purpose | Example |
| --- | --- | --- |
| `BASE_URL` | Backend base URL, including the `/api/v1` prefix | `http://localhost:8000/api/v1` |

`main.dart` loads `.env` before registering dependencies. `AppConstant.baseUrl` supplies the address to Dio, and `pubspec.yaml` includes `.env` as an application asset.

| Development target | Example base URL |
| --- | --- |
| Android emulator | `http://10.0.2.2:8000/api/v1` |
| iOS simulator on the backend host | `http://localhost:8000/api/v1` |
| Desktop application on the backend host | `http://localhost:8000/api/v1` |
| Physical device | `http://<computer-lan-ip>:8000/api/v1` |
| Hosted API | `https://<api-host>/api/v1` |

For physical-device development, use a backend address reachable from that device. Browser development also requires the API to allow the frontend origin through CORS. Configure local HTTP transport permissions for the target platform when using an HTTP development server; use an HTTPS API URL for deployed environments.

Access tokens are managed by `TokenStorageService`. The environment file supplies application configuration, while authenticated requests obtain their token from secure storage.

## Commands

Run these commands from `frontend/`.

| Command | Behavior |
| --- | --- |
| `flutter pub get` | Resolve and install package dependencies |
| `flutter devices` | List available application targets |
| `flutter run -d <device-id>` | Run on a selected target |
| `flutter analyze` | Analyze the Dart source using the project lint configuration |
| `flutter test` | Run the test suite |
| `dart format lib test` | Format application and test source |
| `dart run build_runner build --delete-conflicting-outputs` | Regenerate Freezed, JSON, and Retrofit files |
| `dart run build_runner watch --delete-conflicting-outputs` | Regenerate source as annotated files change |
| `flutter clean` | Clear generated Flutter build output |
| `flutter build apk --debug` | Build a debug Android APK |
| `flutter build appbundle` | Build an Android app bundle |
| `flutter build ios --debug` | Build an iOS debug application |
| `flutter build web` | Build the web application |
| `flutter build macos` | Build the macOS application |
| `flutter build windows` | Build the Windows application |
| `flutter build linux` | Build the Linux application |

Platform builds use the corresponding host toolchain. For example, iOS and macOS builds use Xcode on macOS.

## Project structure

```text
frontend/
├── assets/
│   ├── images/                       # Splash and application imagery
│   ├── img/tours/                    # Bundled tour images
│   └── sample_data.json              # Sample tour data
├── lib/
│   ├── main.dart                     # Startup, theme, and route configuration
│   ├── core/
│   │   ├── apistatus/                # Shared request-state values
│   │   ├── constants/                # Environment-backed configuration
│   │   ├── di/                       # GetIt service locator
│   │   ├── errors/                   # Typed exceptions and error conversion
│   │   ├── network/                  # Dio, response envelopes, and safe calls
│   │   ├── routing/                  # Route names and page generation
│   │   ├── storage/                  # Secure access-token operations
│   │   └── theme/                    # Colors, typography, spacing, and theme
│   └── features/
│       ├── auth/
│       │   ├── data/                 # Auth services, request models, and mappers
│       │   ├── domain/               # Auth entities, parameters, and contracts
│       │   └── presentation/         # Login, signup, forgot/reset password
│       ├── overview/presentation/    # Bottom navigation and selected-tab state
│       ├── profile/
│       │   ├── data/                 # Profile service, model, and repository
│       │   ├── domain/               # Profile entity and repository contract
│       │   └── presentation/         # Profile screens and update BLoC
│       ├── splash/
│       │   ├── data/                 # Current-user API and mapping
│       │   ├── domain/               # Current-user entity and contract
│       │   └── presentation/         # Startup session check and splash screen
│       └── tours/
│           ├── data/                 # Tour service, models, and mapping
│           ├── domain/               # Tour entities and repository contract
│           └── presentation/         # Catalog, details, creation, and BLoCs
├── test/features/tours/data/repository/
│   └── tour_repositoryimpl_test.dart
├── android/
├── ios/
├── web/
├── macos/
├── windows/
├── linux/
├── analysis_options.yaml
├── pubspec.yaml
└── pubspec.lock
```

Generated `.freezed.dart` and `.g.dart` files sit beside their source declarations and are tracked with the application source.

## Application architecture

Each feature groups its data, domain, and presentation code. Shared infrastructure lives under `lib/core/`.

```text
Screen or widget
      │ dispatches an event
      ▼
BLoC
      │ calls a repository contract
      ▼
Repository implementation
      │ creates requests and maps responses
      ▼
Retrofit service → Shared Dio client → Zeptra API
      │
      ▼
API model → Domain entity → ApiResult → BLoC state → UI
```

### Presentation layer

Screens and widgets render BLoC state and dispatch events for form changes, submissions, and data loading. BLoCs coordinate asynchronous operations and expose the values needed by their screens. `BlocBuilder` rebuilds presentation content, while listeners handle effects such as navigation and feedback messages.

### Domain layer

Domain entities describe values used by the application, such as a tour, a starting location, or a user profile. Repository contracts define operations such as `getTours`, `createTour`, `login`, and `updateProfile`. Auth parameter classes group inputs before they are converted into API request models.

### Data layer

Retrofit services declare HTTP routes and request bodies. Repositories call these services through `apiSafeCall`, transform JSON-backed models into domain entities, and return `ApiResult` values. Mappers centralize conversions, including nested tour locations and tour creation payloads.

### Dependency injection

`setUpLocator()` in `core/di/service_locator.dart` registers infrastructure before the widget tree starts.

| Lifetime | Dependencies |
| --- | --- |
| Lazy singleton | Dio client, token storage, API services, repositories, and shared splash/session BLoC |
| Factory | Login, signup, tour list, tour creation, profile, forgot-password, and reset-password BLoCs |

Feature dependencies follow the chain `Dio → API service → repository → BLoC`. Registering `ToursBloc` also dispatches its initial `getAllTours` event.

## Startup and navigation

Startup follows this sequence:

1. Initialize Flutter bindings.
2. Load `.env`.
3. Register dependencies through GetIt.
4. Start `MyApp` with the shared theme and route generator.
5. Open the splash screen and dispatch the authentication-status check.
6. Read the saved access token and load `/users/me` when a token is available.
7. Open the overview shell with the resulting account state.

The overview shell contains Home and Profile tabs. `OverviewBloc` manages the selected navigation index.

| Route | Screen | Input |
| --- | --- | --- |
| `/` | Splash | Startup entry point |
| `/overview` | Overview | Home/Profile shell |
| `/home` | Home | Tour catalog |
| `/login` | Login | Email and password |
| `/register` | Signup | Name, email, password, and confirmation |
| `/forgot-password` | Forgot password | Account email |
| `/reset-password` | Reset password | Email passed as the route argument |

Route names and page construction are centralized in `core/routing/route_manager.dart`. Tour cards open their detail page with the selected tour entity, and tour creation opens through a bottom sheet.

## Authentication and sessions

### Registration

The signup form collects `name`, `email`, `password`, and `confirmPassword`. `SignupBloc` passes those values to the auth repository, which builds a `SignupRequestModel` and calls `POST /users/signup`.

The repository extracts the returned token from the response data, writes it to secure storage, and maps the response to a signup entity.

### Login

The login form collects email and password. `LoginBloc` submits `LoginParams` through `AuthRepository.login`, and the repository calls `POST /users/login`. A returned access token is stored before the successful result is passed back to presentation code.

### Token storage and request authentication

`TokenStorageService` wraps Flutter Secure Storage with read, write, and delete operations for the `access_token` key. Storage operations use the shared `ApiResult` abstraction.

The Dio request interceptor reads the saved token on each request. When a token is present, it adds:

```http
Authorization: Bearer YOUR_ACCESS_TOKEN
```

### Session loading

`SplashBloc` reads secure storage and uses `GetMeRepository` to fetch the authenticated user. Its state holds the authentication flag, loading status, username, and user email. The profile flow uses these account values when initializing its form.

## Password recovery

Password recovery is implemented across the forgot-password screen, reset-password screen, their BLoCs, and the auth repository.

1. Enter the account email in the forgot-password form.
2. Submit `POST /users/forgot-password` through `ForgotPasswordBloc`.
3. Receive the backend's six-digit OTP by email.
4. Open the reset-password screen with the account email as a route argument.
5. Enter the verification code, new password, and matching confirmation.
6. Submit `PATCH /users/reset-password/{token}`, using the verification code as the token path parameter.
7. Store the returned access token through the auth repository.

The reset screen includes numeric code entry, password visibility controls, and confirmation validation. Backend mail delivery uses the SMTP variables described in the [backend environment reference](../backend/README.md#environment-variables).

## Tour browsing and creation

### Catalog and sorting

`ToursBloc` requests tours through `TourRepository.getTours`. The repository calls `GET /tours`, maps the returned list into `TourEntity` objects, and exposes the result to the catalog.

The sorting menu dispatches a new fetch event with the selected backend field:

| Menu option | Query |
| --- | --- |
| Name | `sort=name` |
| Price | `sort=price` |
| Difficulty | `sort=difficulty` |

The same repository and service path handles the initial load and subsequent sorted loads.

### Tour details

Selecting a tour opens `TourFacts` with its domain entity. Tour data includes the name, price, difficulty, summary, cover image, and optional descriptive, rating, guide, date, and location information.

### Creation form

`CreateTourBottomSheet` composes focused widgets from `presentation/widgets/create_tour/`:

| Form component | Responsibility |
| --- | --- |
| Tour details fields | Name, price, difficulty, summary, and cover image |
| Start location fields | Starting latitude, longitude, and description |
| Tour location fields | Itinerary stop coordinates, description, and day |
| Optional tour fields | Group size and additional image references |
| Shared tour form field | Reusable input presentation and validation |

Input changes update `CreateNewTourBloc`. On submission, the BLoC creates a `TourEntity`, including its location entities, and passes it to `TourRepository.createTour`.

The request mapper serializes the entity into the JSON body for `POST /tours`. Geographic points use GeoJSON coordinate order:

```json
{
  "type": "Point",
  "coordinates": [74.3, 35.9]
}
```

The first coordinate is longitude and the second is latitude. Optional values are included when supplied, and dates are serialized as ISO 8601 strings. The BLoC exposes loading, success, and failure states for submission feedback.

## Profile management

The profile feature contains the account screen, update form, `ProfileBloc`, and its repository/service layer.

`ProfileBloc` initializes name and email from the shared splash state. Form events update those values, and submission calls `ProfileRepository.updateProfile` with:

```json
{
  "name": "Example Traveler",
  "email": "traveler@example.com"
}
```

The repository sends `PATCH /users/update-current-user`, maps the returned profile data, and returns the updated name, email, and response message. The backend permits this operation for authenticated `user` and `admin` accounts.

## API integration

All paths below are relative to `BASE_URL`, which includes `/api/v1`.

| Service | Method | Path | Request input |
| --- | --- | --- | --- |
| `AuthApiServices` | `POST` | `/users/signup` | Name, email, password, confirmation |
| `AuthApiServices` | `POST` | `/users/login` | Email and password |
| `AuthApiServices` | `POST` | `/users/forgot-password` | Email |
| `AuthApiServices` | `PATCH` | `/users/reset-password/{token}` | OTP path value, password, confirmation |
| `GetMeApiServices` | `GET` | `/users/me` | Stored bearer token |
| `ProfileApiServices` | `PATCH` | `/users/update-current-user` | Name and email |
| `TourApiService` | `GET` | `/tours` | Optional `sort` query value |
| `TourApiService` | `POST` | `/tours` | Serialized tour entity |

### HTTP configuration

The shared Dio client sets:

- The environment-backed base URL.
- A 30-second connection timeout and 30-second receive timeout.
- `Content-Type: application/json` and `Accept: application/json` headers.
- A request interceptor for the stored bearer token.

### Response envelopes

`ApiResponse<T>` models the API's response envelope:

| Field | Meaning |
| --- | --- |
| `status` | Response outcome |
| `statusCode` | HTTP status represented in the response |
| `message` | Human-readable response message |
| `data` | Typed resource, resource list, or authentication payload |

Auth response data contains the token consumed by the auth repository. Resource responses are decoded into their feature models before mapping to domain entities.

## Data models and mapping

### Tour data

| Field group | Model fields |
| --- | --- |
| Identity | `_id` mapped to `id`, and `name` |
| Tour facts | `duration`, `maxGroupSize`, `difficulty`, and `price` |
| Ratings | `ratingsAverage` and `ratingsQuantity` |
| Description | `summary` and `description` |
| Media | `imageCover` and `images` |
| Scheduling | `startDates` |
| Guides | `guides` as JSON objects |
| Geography | `startLocation` and `locations` |

`StartLocation` describes the starting point's type, coordinates, description, and address. `TourLocation` describes an itinerary stop with its ID, point, description, and tour day.

`TourMapper.toEntity()` converts API models into domain values. `TourCreateRequestMapper.toCreateRequestJson()` performs the outbound conversion for creation, including nested location objects and date serialization.

### Account data

The auth feature provides separate request and response models for signup, login, and password reset, plus a forgot-password request model. Profile and splash features each define their current-user or profile models, domain entities, and mapping extensions.

This separation lets the API layer handle JSON fields while screens and BLoCs consume feature-specific values.

## State management and responses

| BLoC | Responsibility |
| --- | --- |
| `SplashBloc` | Session lookup and current-user loading |
| `OverviewBloc` | Selected navigation tab |
| `LoginBloc` | Login inputs and submission |
| `SignupBloc` | Registration inputs and submission |
| `ForgotPasswordBloc` | Recovery email and request status |
| `ResetPasswordBloc` | OTP, new password, confirmation, and reset submission |
| `ToursBloc` | Tour loading and sorting |
| `CreateNewTourBloc` | Tour form state and creation |
| `ProfileBloc` | Profile form state and updates |

`ApiResult<T>` represents success with typed data or failure with an application exception. `apiSafeCall` wraps asynchronous operations and converts exceptions through `ApiExceptionHandler`.

The exception layer represents network failures, timeouts, invalid requests, unauthorized or forbidden responses, missing resources, server errors, and unexpected failures. BLoCs translate these results into presentation state and messages, keeping response handling consistent across features.

## Theme and assets

`AppTheme.light` is applied at the application root. Shared theme files define colors, typography, spacing, and sizes used by screens and forms.

The asset configuration includes splash artwork, local tour imagery, sample data, and image/data directories from the adjacent backend. Keep the `frontend/` and `backend/` directories together when working with the monorepo so those relative asset paths resolve.

## Development and verification

### Source generation

Run Build Runner after changing Freezed declarations, JSON model fields, or Retrofit service methods:

```bash
dart run build_runner build --delete-conflicting-outputs
```

Update the annotated source declarations and regenerate their companion `.freezed.dart` and `.g.dart` files together.

### Analysis and formatting

```bash
flutter analyze
dart format lib test
```

The analyzer reads the lint configuration in `analysis_options.yaml`.

### Repository tests

```bash
flutter test
```

The tour repository tests use a fake `TourApiService` and verify:

- Tour list responses map to the expected entity fields.
- Tour creation serializes the expected request values and maps the returned tour.

Run that file directly with:

```bash
flutter test test/features/tours/data/repository/tour_repositoryimpl_test.dart
```

The fake service supplies response models and captures the creation request body, allowing repository behavior to be checked locally.

## Platform builds

Host projects are included for Android, iOS, web, macOS, Windows, and Linux. Use `flutter devices` to select an installed target and configure its API address before running.

| Target | Build command | Toolchain |
| --- | --- | --- |
| Android | `flutter build apk --debug` | Android SDK |
| iOS | `flutter build ios --debug` | macOS and Xcode |
| Web | `flutter build web` | Flutter web tooling |
| macOS | `flutter build macos` | macOS and Xcode |
| Windows | `flutter build windows` | Windows desktop build tools |
| Linux | `flutter build linux` | Linux desktop build tools |

Flutter writes generated build artifacts under `build/`.
