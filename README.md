# Zeptra

<p>
  <a href="https://flutter.dev"><img alt="Flutter" src="https://img.shields.io/badge/Flutter-02569B?style=flat-square&logo=flutter&logoColor=white"></a>
  <a href="https://nodejs.org"><img alt="Node.js" src="https://img.shields.io/badge/Node.js-339933?style=flat-square&logo=nodedotjs&logoColor=white"></a>
  <a href="https://expressjs.com"><img alt="Express" src="https://img.shields.io/badge/Express-000000?style=flat-square&logo=express&logoColor=white"></a>
  <a href="https://www.mongodb.com"><img alt="MongoDB" src="https://img.shields.io/badge/MongoDB-47A248?style=flat-square&logo=mongodb&logoColor=white"></a>
</p>

Zeptra is a full-stack tour discovery and planning app built with Flutter, Node.js, Express, and MongoDB. It brings together tour browsing and creation, account registration and login, profile management, and email-based password recovery. Its REST API also provides tour reviews, location-based discovery, tour statistics, and departure planning.

The project is organized as a monorepo: `frontend/` contains the Flutter application and `backend/` contains the API. Each application has its own dependencies, configuration, and development commands, while sharing one repository and a common API contract.

## Contents

- [Features](#features)
- [Technology stack](#technology-stack)
- [System architecture](#system-architecture)
- [Repository structure](#repository-structure)
- [Local setup](#local-setup)
- [Environment configuration](#environment-configuration)
- [Application flows](#application-flows)
- [API reference](#api-reference)
- [Request examples](#request-examples)
- [Filtering, sorting, and location queries](#filtering-sorting-and-location-queries)
- [Data models and relationships](#data-models-and-relationships)
- [Authentication and request handling](#authentication-and-request-handling)
- [Development commands](#development-commands)
- [Sample data](#sample-data)
- [Testing and source generation](#testing-and-source-generation)
- [Platform builds](#platform-builds)
- [Project documentation](#project-documentation)
- [Author and license](#author-and-license)

## Features

### Flutter application

- **Account registration and login:** validated forms backed by the authentication API.
- **Persistent sessions:** access tokens saved in secure storage and attached to API requests, with current-user loading at startup.
- **Password recovery:** email submission, six-digit OTP verification, and password reset with confirmation.
- **Tour catalog:** API-backed tour loading and sorting by name, price, or difficulty.
- **Tour details:** a dedicated view built from the selected tour's data.
- **Tour creation:** a form covering tour details, starting coordinates, itinerary location, group size, and image references.
- **Profile management:** guest and authenticated profile views, with name and email updates.
- **Navigation and styling:** a splash screen, Home/Profile navigation shell, named authentication routes, and shared Material styling.

### REST API

- **Tours:** create, read, update, and delete operations with filtering, sorting, field selection, and pagination.
- **Discovery:** a top-five tour alias, radius-based searches, and distance calculations from a supplied location.
- **Reports:** difficulty-based tour statistics and monthly departure plans.
- **Accounts:** signup, login, current-user retrieval, profile updates, password changes, and email OTP recovery.
- **Reviews:** standalone and tour-scoped review routes, ratings, author references, and stored tour rating summaries.
- **Access control:** JWT authentication and route-specific permissions for account roles.
- **Request processing:** schema validation, shared response envelopes, centralized error handling, and request middleware.

## Technology stack

| Layer | Technologies | Role |
| --- | --- | --- |
| Application | Flutter, Dart | Screens, forms, navigation, and platform builds |
| State management | BLoC, Freezed | Feature events, immutable state, and asynchronous UI updates |
| Client networking | Dio, Retrofit | HTTP configuration, token injection, and typed API services |
| Client infrastructure | GetIt, Flutter Secure Storage, Flutter Dotenv | Dependency injection, token persistence, and configuration |
| API runtime | Node.js, Express 5, JavaScript ES modules | HTTP routing and application logic |
| Database | MongoDB, Mongoose 9 | Documents, relationships, validation, indexes, and aggregation |
| Authentication | JSON Web Token, bcryptjs | Signed access tokens and password hashing |
| Email | Nodemailer | SMTP delivery of password-recovery codes |
| Validation and middleware | Zod, Helmet, express-rate-limit, HPP, XSS sanitizer | Request validation and HTTP middleware |
| Development | Flutter Test, Build Runner, ESLint, Prettier | Tests, generated source, analysis, and formatting |

Dependency constraints are recorded in each application's manifest. `backend/package-lock.json` and `frontend/pubspec.lock` record resolved package versions.

## System architecture

```text
Flutter application
  Screens and widgets
         │
  Feature BLoCs
         │
  Repository contracts and implementations
         │
  Retrofit services + Dio + secure token storage
         │ JSON over HTTP / Bearer JWT
         ▼
Express API — /api/v1
  Request middleware and validation
         │
  Resource routers and authentication
         │
  Controllers and shared CRUD handlers
         │
  Mongoose models ──────────────► MongoDB
         │
  Password recovery ────────────► SMTP email delivery
```

### Frontend organization

Features are grouped into data, domain, and presentation layers. Screens dispatch events to BLoCs, which call repository contracts. Repository implementations invoke typed API services, map response models into domain entities, and return `ApiResult` values. Shared networking, storage, routing, and theme code lives under `lib/core/`.

### Backend organization

`src/app.js` configures Express middleware and resource routers. `src/server.js` connects to MongoDB and starts the HTTP server. Controllers implement feature operations or bind Mongoose models to shared CRUD handlers. Model schemas define persisted fields, relationships, hooks, and indexes.

### Response contract

API responses use an envelope containing `status`, `statusCode`, `message`, and `data`. The Flutter client decodes this structure through `ApiResponse<T>` and maps resource data into feature entities. Authentication responses include the access token and user information inside `data`.

## Repository structure

```text
Zeptra/
├── backend/
│   ├── src/
│   │   ├── app.js                 # Express application and middleware
│   │   ├── server.js              # Database connection and HTTP server
│   │   ├── controller/            # Auth, tours, users, reviews, CRUD, and errors
│   │   ├── routes/                # Resource endpoint definitions
│   │   ├── models/                # Mongoose schemas, hooks, and indexes
│   │   ├── validation/            # Zod request schemas
│   │   ├── middleware/            # Request validation middleware
│   │   └── utils/                 # Query helpers, responses, errors, and email
│   ├── dev-data/data/             # Tour, user, and review fixtures
│   ├── public/                    # Bundled images and assets
│   ├── package.json
│   ├── package-lock.json
│   └── README.md
├── frontend/
│   ├── lib/
│   │   ├── main.dart              # Environment loading and application startup
│   │   ├── core/                  # Network, storage, DI, routing, and theme
│   │   └── features/
│   │       ├── auth/              # Signup, login, and password recovery
│   │       ├── overview/          # Home/Profile navigation shell
│   │       ├── profile/           # Account display and profile editing
│   │       ├── splash/            # Startup and current-user loading
│   │       └── tours/             # Catalog, detail, and creation flows
│   ├── assets/                    # Application imagery and sample data
│   ├── test/                      # Tour repository tests
│   ├── android/                   # Android host project
│   ├── ios/                       # iOS host project
│   ├── web/                       # Web host project
│   ├── macos/                     # macOS host project
│   ├── windows/                   # Windows host project
│   ├── linux/                     # Linux host project
│   ├── pubspec.yaml
│   ├── pubspec.lock
│   └── README.md
├── .gitignore
└── README.md
```

## Local setup

### Requirements

- Node.js compatible with the locked backend dependencies and npm.
- MongoDB, either locally or through a hosted connection URI.
- Flutter with a Dart SDK satisfying `^3.12.2`.
- A configured Flutter device or platform target.
- SMTP credentials for password-recovery email delivery.

### 1. Configure the backend

From the repository root:

```bash
cd backend
npm ci
```

Create `backend/.env`:

```dotenv
NODE_ENV=development
PORT=8000
MONGO_DB_URL=mongodb://127.0.0.1:27017/zeptra

JWT_SECRET=replace-with-a-long-random-secret
JWT_EXPIRES_IN=90d

EMAIL_HOST=smtp.example.com
EMAIL_PORT=465
EMAIL_USERNAME=your-smtp-account@example.com
EMAIL_PASSWORD=your-smtp-password
```

Set the database URI and email values for your environment, then start the API:

```bash
npm start
```

The default API address is `http://localhost:8000/api/v1`. The server reports its listening port and MongoDB connection in the terminal.

### 2. Configure the frontend

In another terminal, starting from the repository root:

```bash
cd frontend
flutter pub get
```

Create `frontend/.env`:

```dotenv
BASE_URL=http://localhost:8000/api/v1
```

Use the address appropriate for the target device:

| Target | Example `BASE_URL` |
| --- | --- |
| Android emulator | `http://10.0.2.2:8000/api/v1` |
| iOS simulator on the backend host | `http://localhost:8000/api/v1` |
| Desktop on the backend host | `http://localhost:8000/api/v1` |
| Physical device | `http://<computer-lan-ip>:8000/api/v1` |
| Hosted API | `https://<api-host>/api/v1` |

### 3. Run the application

From `frontend/`:

```bash
flutter devices
flutter run -d <device-id>
```

Register an account or log in to load the authenticated tour catalog. The client stores the returned token and attaches it to subsequent requests. You can then browse and sort tours, open tour details, create a tour, and update your profile.

## Environment configuration

### Backend

| Variable | Purpose | Example |
| --- | --- | --- |
| `NODE_ENV` | Development logging and error-response mode | `development` or `production` |
| `PORT` | HTTP listening port | `8000` |
| `MONGO_DB_URL` | MongoDB connection URI | `mongodb://127.0.0.1:27017/zeptra` |
| `JWT_SECRET` | Secret used to sign and verify access tokens | A long random value |
| `JWT_EXPIRES_IN` | Access-token lifetime | `90d` |
| `EMAIL_HOST` | SMTP server hostname | Your email provider's SMTP host |
| `EMAIL_PORT` | SMTP port | `465` for the configured secure transport |
| `EMAIL_USERNAME` | SMTP account and sender address | Your configured email account |
| `EMAIL_PASSWORD` | SMTP account credential | Your provider's SMTP password |

The mail utility uses a secure SMTP connection and sends messages from `EMAIL_USERNAME`.

### Frontend

| Variable | Purpose |
| --- | --- |
| `BASE_URL` | API host and version prefix used by the shared Dio client |

The frontend loads `.env` before dependency registration. It is bundled as an application asset and holds the API address; access tokens are stored separately through Flutter Secure Storage.

The root `.gitignore` covers environment files, Node dependencies, Flutter-generated build output, and platform artifacts. Keep backend credentials in local configuration and use example values in shared templates.

## Application flows

### Registration, login, and session loading

1. The user submits registration or login details through a validated form.
2. The feature BLoC calls the authentication repository.
3. Retrofit sends the request to the backend.
4. The backend creates or authenticates the account and returns a signed JWT.
5. The repository saves the token in secure storage.
6. Dio reads the token when constructing subsequent authenticated requests.

At startup, the splash flow checks for a stored token and calls `/users/me` to load the account. The resulting authentication state, name, and email are available to the profile flow.

### Password recovery

The user submits an email address through the forgot-password screen. The backend generates a six-digit code, stores its SHA-256 hash with a ten-minute expiry, and emails the code. The reset screen collects that code and a new password with confirmation. A successful reset returns a new access token, which the client stores.

### Tour browsing and creation

The catalog fetches tours through `ToursBloc`. Selecting a sort option requests the same collection with `sort=name`, `sort=price`, or `sort=difficulty`. Selecting a tour opens its detail screen with the loaded entity.

The creation bottom sheet separates tour details, starting location, itinerary location, and optional values into reusable form sections. On submission, `CreateTourBloc` builds a domain entity and the repository serializes it into the creation request. Geographic points use `[longitude, latitude]` coordinate order.

### Profile updates

The profile form initializes with account values from the shared session state. `ProfileBloc` submits changed name and email values to `/users/update-current-user`, then exposes the returned profile and response message to the screen.

## API reference

All paths below are relative to `/api/v1`. Send JSON bodies with `Content-Type: application/json`. **Authenticated** means an active account with a valid bearer token; role entries additionally require the named role.

### Accounts and authentication

| Method | Path | Access | Purpose |
| --- | --- | --- | --- |
| `POST` | `/users/signup` | Public | Register with name, email, password, and confirmation |
| `POST` | `/users/login` | Public | Authenticate with email and password |
| `POST` | `/users/forgot-password` | Public | Request an email OTP |
| `PATCH` | `/users/reset-password/:token` | Public, with OTP | Set a new password using the emailed code |
| `PATCH` | `/users/update-password` | Authenticated | Change a password using the current password |
| `GET` | `/users/me` | Authenticated | Retrieve the current account |
| `PATCH` | `/users/update-current-user` | `user`, `admin` | Update profile name and email |
| `GET` | `/users` | `admin` | List active accounts |
| `GET` | `/users/:id` | Authenticated | Retrieve an account by ID |
| `DELETE` | `/users/:id` | `admin` | Delete an account |

### Tours

| Method | Path | Access | Purpose |
| --- | --- | --- | --- |
| `GET` | `/tours` | Authenticated | List tours with query options |
| `POST` | `/tours` | Authenticated | Create a tour |
| `GET` | `/tours/:id` | Public | Retrieve tour details and reviews |
| `PATCH` | `/tours/:id` | `admin` | Update a tour |
| `DELETE` | `/tours/:id` | `admin` | Delete a tour |
| `GET` | `/tours/top-5-cheap` | Public | Retrieve the top-five alias result |
| `GET` | `/tours/tour-stats` | Public | Aggregate tour statistics by difficulty |
| `GET` | `/tours/monthly-plan/:year` | Public | Group departures by month |
| `GET` | `/tours/within/:distance/:latlng/:unit` | Public | Find starting points within a radius |
| `GET` | `/tours/distances/:latlng/:unit` | Public | Calculate distances from a point |

### Reviews

| Method | Path | Access | Purpose |
| --- | --- | --- | --- |
| `GET` | `/reviews` | Public | List reviews |
| `POST` | `/reviews/create-review` | `user` | Create a review |
| `PATCH` | `/reviews/:id` | `user` | Update a review |
| `DELETE` | `/reviews/:id` | `user`, `admin` | Delete a review |

The review router is also mounted at `/tours/:tourId/reviews`. For example, `GET /tours/:tourId/reviews` lists reviews for a tour, and `POST /tours/:tourId/reviews/create-review` creates a review using that tour context.

## Request examples

### Register an account

```bash
curl -X POST http://localhost:8000/api/v1/users/signup \
  -H 'Content-Type: application/json' \
  -d '{
    "name": "Example Traveler",
    "email": "traveler@example.com",
    "password": "example-password-123",
    "confirmPassword": "example-password-123"
  }'
```

The authentication response follows this structure:

```json
{
  "status": "success",
  "statusCode": 201,
  "message": "Account created successfully.",
  "data": {
    "token": "YOUR_ACCESS_TOKEN",
    "user": {
      "name": "Example Traveler",
      "email": "traveler@example.com"
    }
  }
}
```

### Fetch tours sorted by price

Replace `YOUR_ACCESS_TOKEN` with the token returned by signup or login:

```bash
curl 'http://localhost:8000/api/v1/tours?sort=price' \
  -H 'Authorization: Bearer YOUR_ACCESS_TOKEN'
```

### Update a profile

```bash
curl -X PATCH http://localhost:8000/api/v1/users/update-current-user \
  -H 'Authorization: Bearer YOUR_ACCESS_TOKEN' \
  -H 'Content-Type: application/json' \
  -d '{"name":"Updated Traveler","email":"traveler@example.com"}'
```

## Filtering, sorting, and location queries

The API's shared query helper supports the following collection options:

| Operation | Example query | Meaning |
| --- | --- | --- |
| Filter by field | `difficulty=easy` | Match a field value |
| Numeric comparison | `price[gte]=100&price[lte]=500` | Select a price range |
| Ascending sort | `sort=price` | Order by increasing price |
| Multiple sort fields | `sort=price,-ratingsAverage` | Sort by price, then descending rating |
| Field selection | `fields=name,price,summary` | Select response fields |
| Pagination | `page=2&limit=10` | Request the second page of ten records |

A combined request can use:

```text
/api/v1/tours?difficulty=easy&price[lte]=500&sort=price&fields=name,price,summary&page=1&limit=10
```

Location endpoints accept `latlng` as `latitude,longitude` and `unit` as `km` or `mi`:

```text
/api/v1/tours/within/100/35.9,74.3/km
/api/v1/tours/distances/35.9,74.3/km
```

Tour documents store GeoJSON coordinates as `[longitude, latitude]`. The starting-location `2dsphere` index supports spherical location queries.

## Data models and relationships

| Model | Main data | Relationships |
| --- | --- | --- |
| User | Name, email, password hash, role, photo, account state, and recovery metadata | Referenced by tours as guides and by reviews as authors |
| Tour | Name, slug, price, difficulty, duration, group size, descriptions, images, dates, ratings, and locations | References guides; exposes related reviews through virtual population |
| Review | Review text, rating, creation date, user, and tour | Links one author to one tour |

### Tour data

Tours store a starting point and itinerary locations as GeoJSON points. Guide references are populated with name and photo. A derived `durationWeeks` property converts the stored duration, and save middleware generates a slug from the tour name.

Tour indexes cover price/rating ordering, unique slugs, and starting-point geography. Review hooks recalculate the tour's stored average rating and review count after review changes.

### Account and review data

New accounts receive the `user` role. The user schema supports `user`, `guide`, `lead-guide`, and `admin`. Passwords are hashed with bcrypt before storage, and recovery codes are stored as hashes with an expiry time.

Reviews reference both their author and tour. A compound unique index on the user/tour pair enforces one review per user per tour. Review queries populate the author's name and photo.

## Authentication and request handling

Protected routes authenticate requests through the header:

```http
Authorization: Bearer YOUR_ACCESS_TOKEN
```

The backend verifies the token and loads its active account before applying route-specific role checks. The Flutter Dio interceptor supplies the stored token automatically.

Express configures JSON parsing, Helmet headers, duplicate-query-parameter handling, XSS sanitization, and a limit of 100 requests per IP per hour under `/api`. Development requests are logged with Morgan. Zod schemas validate selected authentication and review bodies, while Mongoose validates model data.

Controllers forward asynchronous failures to centralized error handling. On the client, `apiSafeCall` translates transport and application exceptions into typed results, and BLoCs expose request state and messages to their screens.

## Development commands

### Backend

Run from `backend/`:

| Command | Purpose |
| --- | --- |
| `npm ci` | Install locked dependencies |
| `npm start` | Start the server with Node's file watcher |
| `npm run start:debug` | Start with the inspector on port `9229` |
| `npm run start:prod` | Start in production mode |
| `NODE_ENV=production node src/server.js` | Start in production mode on a POSIX shell |

### Frontend

Run from `frontend/`:

| Command | Purpose |
| --- | --- |
| `flutter pub get` | Resolve dependencies |
| `flutter devices` | List available targets |
| `flutter run -d <device-id>` | Launch the application |
| `flutter analyze` | Analyze Dart source |
| `flutter test` | Run the test suite |
| `dart format lib test` | Format source and tests |
| `dart run build_runner build --delete-conflicting-outputs` | Regenerate Freezed, JSON, and Retrofit source |
| `dart run build_runner watch --delete-conflicting-outputs` | Watch annotated sources and regenerate on changes |
| `flutter clean` | Clear Flutter build output |

## Sample data

The backend includes linked tour, user, and review fixtures under `backend/dev-data/data/`. To import them into the database configured by `MONGO_DB_URL`, run from `backend/`:

```bash
node dev-data/data/import-data-to-db.js --import
```

The import utility reads `tours.json`, `reviews.json`, and `users.json`. Their document IDs connect review authors and tours across the fixture files.

Application imagery lives under frontend assets and backend asset directories. The Flutter asset configuration references both, so keep the monorepo's directory layout when building the application.

## Testing and source generation

### Flutter repository tests

The tour repository tests use a fake API service to verify response-to-entity mapping and tour creation payload serialization. Run the suite from `frontend/`:

```bash
flutter test
```

To run the repository test file directly:

```bash
flutter test test/features/tours/data/repository/tour_repository_impl_test.dart
```

### Generated code

Freezed generates immutable model, event, and state helpers. JSON Serializable generates JSON conversions, and Retrofit generates HTTP service implementations.

After changing their source declarations, run from `frontend/`:

```bash
dart run build_runner build --delete-conflicting-outputs
flutter analyze
```

Generated `.g.dart` and `.freezed.dart` files are tracked alongside the annotated source files.

## Platform builds

The Flutter project includes Android, iOS, web, macOS, Windows, and Linux host projects. Run build commands from `frontend/` with the corresponding platform toolchain installed.

| Target | Command |
| --- | --- |
| Android APK | `flutter build apk --debug` |
| Android app bundle | `flutter build appbundle` |
| iOS | `flutter build ios --debug` |
| Web | `flutter build web` |
| macOS | `flutter build macos` |
| Windows | `flutter build windows` |
| Linux | `flutter build linux` |

Configure the API address for the target environment. For local HTTP development, configure the target's transport permissions. Browser deployments require the API to allow the frontend origin through CORS. Hosted environments use an HTTPS API address.

## Project documentation

| Document | Coverage |
| --- | --- |
| [Backend README](backend/README.md) | API setup, routes, permissions, query options, models, and database fixtures |
| [Frontend README](frontend/README.md) | Feature architecture, screen flows, BLoCs, services, mapping, navigation, and platform setup |

## Author and license

Created by **Talha Arif**. The backend package declares the **ISC** license.
