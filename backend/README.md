# Zeptra API

Zeptra is a REST API for tours, user accounts, and tour reviews. It uses Node.js with Express and MongoDB with Mongoose, and includes JWT authentication, role-based access, password recovery by email, tour statistics, and location-based searches.

This README describes the current source, including the geospatial and review-rating work from November 20–21, 2026. Zeptra exposes a JSON API; the bundled `public/` assets are not mounted by Express.

## Contents

- [Features and stack](#features-and-stack)
- [Local setup](#local-setup)
- [Environment variables](#environment-variables)
- [Commands](#commands)
- [Project structure](#project-structure)
- [Authentication and permissions](#authentication-and-permissions)
- [API reference](#api-reference)
- [Request examples](#request-examples)
- [Filtering, sorting, and pagination](#filtering-sorting-and-pagination)
- [Data models and indexes](#data-models-and-indexes)
- [Sample data](#sample-data)
- [Responses and errors](#responses-and-errors)
- [Development and verification](#development-and-verification)
- [Current limitations](#current-limitations)
- [Author and license](#author-and-license)

## Features and stack

- **Tours:** CRUD operations, filtering, sorting, field selection, pagination, a top-five alias, difficulty-based statistics, and monthly departure plans.
- **Location searches:** find tour starting points within a radius or list their distances from a supplied point.
- **Accounts:** signup, login, profile reads and updates, password changes, and expiring email reset tokens.
- **Authorization:** `user`, `guide`, `lead-guide`, and `admin` roles with route-specific access rules.
- **Reviews:** standalone and nested routes, one review per user/tour pair, and hooks that recalculate stored tour ratings.
- **Request handling:** Zod validation on selected routes, shared CRUD factories, and centralized error responses.
- **Middleware:** Helmet headers, XSS sanitization, HTTP parameter pollution middleware, and a limit of 100 requests per IP per hour under `/api`.

The project uses JavaScript ES modules, Express 5, Mongoose 9, MongoDB, JSON Web Token, bcryptjs, Nodemailer, Zod, and dotenv. Morgan supplies development request logs; ESLint and Prettier provide development tooling. Exact dependency versions are recorded in `package-lock.json`.

## Local setup

### Requirements

- Node.js **20.19.0 or newer**, based on the locked Mongoose dependency's engine requirement.
- npm.
- A running MongoDB instance, locally or through a hosted connection string.
- SMTP credentials if you want to send password-reset emails.

### Install and run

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
EMAIL_PORT=587
EMAIL_USERNAME=your-smtp-username
EMAIL_PASSWORD=your-smtp-password
```

Replace the placeholder credentials, then start the API:

```bash
npm start
```

The default API base URL is `http://localhost:8000/api/v1`. The server logs its listening port and, separately, a successful database connection. It starts listening independently of the database connection, so a listening message alone does not confirm database readiness.

For a quick database-backed read:

```bash
curl http://localhost:8000/api/v1/tours/top-5-cheap
```

An empty database can return an empty list. See [Sample data](#sample-data) to load fixtures.

## Environment variables

| Variable         | Purpose                                             | Default / requirement                                                                                      |
| ---------------- | --------------------------------------------------- | ---------------------------------------------------------------------------------------------------------- |
| `NODE_ENV`       | Selects request logging and error-response behavior | Set explicitly to `development` or `production`; the error handler has no response branch for other values |
| `PORT`           | HTTP listening port                                 | `8000`                                                                                                     |
| `MONGO_DB_URL`   | MongoDB connection URI                              | Required for database operations                                                                           |
| `JWT_SECRET`     | JWT signing and verification secret                 | Required for authentication                                                                                |
| `JWT_EXPIRES_IN` | JWT lifetime, such as `90d`                         | Configure explicitly; no application default                                                               |
| `EMAIL_HOST`     | SMTP host                                           | Required for reset emails                                                                                  |
| `EMAIL_PORT`     | SMTP port, converted to a number                    | Required for reset emails                                                                                  |
| `EMAIL_USERNAME` | SMTP username                                       | Required for reset emails                                                                                  |
| `EMAIL_PASSWORD` | SMTP password                                       | Required for reset emails                                                                                  |

`.env` is ignored by Git. The email sender is currently hardcoded as `hello@talha.com` in `src/utils/email.js`; change it to a sender supported by your SMTP service when configuring email.

## Commands

| Command                                            | Behavior                                                                   |
| -------------------------------------------------- | -------------------------------------------------------------------------- |
| `npm ci`                                           | Install dependencies from the lockfile, including development dependencies |
| `npm start`                                        | Run `src/server.js` with Node's file watcher                               |
| `npm run start:debug`                              | Run with the inspector on port `9229`                                      |
| `npm run start:prod`                               | Set `NODE_ENV=production` and run with the file watcher                    |
| `NODE_ENV=production node src/server.js`           | Run in production mode without the watcher on a POSIX shell                |
| `node dev-data/data/import-data-to-db.js --import` | Import bundled tours, reviews, and users                                   |
| `node dev-data/data/import-data-to-db.js --delete` | Delete **all tours, reviews, and users** in the configured database        |

Run these commands from `backend/`. The production npm script uses POSIX environment-variable syntax. On Windows, set `NODE_ENV` through your shell or `.env` and run `node src/server.js`.

Keep development dependencies installed with the current manifest: `src/models/tourModel.js` imports `slugify` at runtime, but it is listed under `devDependencies`, so `npm ci --omit=dev` omits a required package.

## Project structure

```text
backend/
├── src/
│   ├── app.js                      # Express middleware, routers, and errors
│   ├── server.js                   # MongoDB connection and HTTP/process lifecycle
│   ├── controller/
│   │   ├── auth.controller.js      # JWTs, access checks, and password flows
│   │   ├── user.controller.js      # User reads, profile updates, and deletion
│   │   ├── tour.controller.js      # Tour CRUD bindings, reports, and geo searches
│   │   ├── review.controller.js    # Review CRUD bindings and reference defaults
│   │   ├── handlerFactory.js       # Shared create/read/update/delete handlers
│   │   └── error.controller.js     # Development/production error responses
│   ├── routes/                     # User, tour, and review endpoint mappings
│   ├── models/                     # Mongoose schemas, hooks, virtuals, and indexes
│   ├── validation/                 # Zod schemas for auth and review requests
│   ├── middleware/validator.js     # Validates and replaces the request body
│   └── utils/                      # Query features, errors, async wrapper, and email
├── tests/
│   ├── integration/controllers/
│   │   ├── auth/                    # Login, signup, and password recovery tests
│   │   └── reviews/                 # Review creation, listing, updates, and deletion
│   ├── support/                     # Shared database setup and test fixtures
│   └── unit/                        # Unit tests for isolated logic
├── dev-data/data/                  # JSON fixtures and import/delete utility
├── public/                         # Bundled assets; not served by app.js
├── .eslintrc.json
├── .prettierrc
├── package.json
└── package-lock.json
```

Requests pass through application middleware, a resource router, any authentication/validation middleware, and a controller. Controllers use Mongoose models directly or through a shared CRUD factory. Async controller errors are forwarded to the final error middleware.

## Authentication and permissions

Signup and login return a JWT in the response's `token` field. Send it on protected requests:

```http
Authorization: Bearer YOUR_JWT
```

The API also sets an HTTP-only `jwt` cookie, with the secure flag enabled in production. However, `protect` currently reads only the Authorization header; sending the cookie alone does not authenticate a request.

New accounts receive the default `user` role. Although the signup schema accepts an optional `role`, the controller does not copy it into the new user. There is no public role-management endpoint; admin and guide roles must be assigned through trusted database administration or fixtures.

In the tables below, **Authenticated** means an active account with a valid JWT, regardless of role. Role-specific entries require both a JWT and the indicated role.

## API reference

All paths below are relative to `/api/v1`. Send JSON bodies with `Content-Type: application/json`. IDs refer to MongoDB document IDs, not tour slugs.

### Users and authentication

| Method   | Path                           | Access                   | Behavior / body                                                   |
| -------- | ------------------------------ | ------------------------ | ----------------------------------------------------------------- |
| `POST`   | `/users/signup`                | Public                   | Create an account: `name`, `email`, `password`, `confirmPassword` |
| `POST`   | `/users/login`                 | Public                   | Issue a JWT: `email`, `password`                                  |
| `POST`   | `/users/forgot-password`       | Public                   | Send a reset email: `email`                                       |
| `PATCH`  | `/users/reset-password/:token` | Public, with reset token | Set `password` and `confirmPassword`                              |
| `PATCH`  | `/users/update-password`       | Authenticated            | Supply `currentPassword`, `password`, `confirmPassword`           |
| `GET`    | `/users`                       | `admin`                  | List active users with shared query options                       |
| `GET`    | `/users/me`                    | Authenticated            | Read the current user's profile                                   |
| `GET`    | `/users/:id`                   | Authenticated            | Read an active user by ID                                         |
| `PATCH`  | `/users/update-current-user`   | `user`, `admin`          | Update the caller's `name` and/or `email`                         |
| `DELETE` | `/users/:id`                   | `admin`                  | Permanently delete an account                                     |

Signup requires passwords of at least eight characters and matching confirmation. Reset tokens expire after ten minutes and are stored as SHA-256 hashes. Password changes use document saves so bcrypt hashing runs. The profile endpoint rejects password changes and ignores fields other than `name` and `email`.

There is no mounted self-deactivation or logout endpoint. Inactive accounts are excluded by model query middleware.

### Tours

| Method   | Path                                    | Access        | Behavior                                                                    |
| -------- | --------------------------------------- | ------------- | --------------------------------------------------------------------------- |
| `GET`    | `/tours`                                | Authenticated | List tours with shared query options                                        |
| `POST`   | `/tours`                                | Authenticated | Create a tour                                                               |
| `GET`    | `/tours/top-5-cheap`                    | Public        | List up to five tours using the alias's fixed sort and limit                |
| `GET`    | `/tours/tour-stats`                     | Public        | Group tours rated at least `4.5` by difficulty and summarize ratings/prices |
| `GET`    | `/tours/monthly-plan/:year`             | Public        | Group departure dates into months for the supplied year                     |
| `GET`    | `/tours/within/:distance/:latlng/:unit` | Public        | Find tour start locations inside a radius                                   |
| `GET`    | `/tours/distances/:latlng/:unit`        | Public        | List tour names and distances, nearest first                                |
| `GET`    | `/tours/:id`                            | Public        | Read a tour with populated reviews                                          |
| `PATCH`  | `/tours/:id`                            | `admin`       | Update a tour with Mongoose update validators                               |
| `DELETE` | `/tours/:id`                            | `admin`       | Permanently delete a tour                                                   |

Find queries exclude `secretTour: true` and populate guides with their names and photos. The visibility filter also affects find-based updates and deletes. Aggregation reports exclude secret tours through a separate model hook.

### Reviews

| Method   | Path                     | Access          | Behavior                                               |
| -------- | ------------------------ | --------------- | ------------------------------------------------------ |
| `GET`    | `/reviews`               | Public          | List reviews with shared query options                 |
| `POST`   | `/reviews/create-review` | `user`          | Create a review; supply `tour`, `review`, and `rating` |
| `PATCH`  | `/reviews/:id`           | `user`          | Update `review` and/or `rating`                        |
| `DELETE` | `/reviews/:id`           | `user`, `admin` | Permanently delete a review                            |

The same router is mounted at `/tours/:tourId/reviews`, giving these nested paths with the same access rules:

```text
GET    /tours/:tourId/reviews
POST   /tours/:tourId/reviews/create-review
PATCH  /tours/:tourId/reviews/:id
DELETE /tours/:tourId/reviews/:id
```

Creation requires review text and a numeric rating from `1` to `5`. A missing `user` reference defaults to the authenticated user; a missing `tour` reference defaults to the nested URL's `tourId`. Supplied references take precedence. Review reads populate the author's name and photo.

The nested list starts with a tour filter. Nested update/delete handlers select by review ID alone, and review writes currently have no authorship check. There is no `GET /reviews/:id` route.

## Request examples

These examples assume the API is running on port `8000`. Replace `YOUR_JWT` and `TOUR_ID` with real values.

### Create an account and sign in

```bash
curl -X POST http://localhost:8000/api/v1/users/signup \
  -H 'Content-Type: application/json' \
  -d '{"name":"Example User","email":"user@example.com","password":"example-password-123","confirmPassword":"example-password-123"}'

curl -X POST http://localhost:8000/api/v1/users/login \
  -H 'Content-Type: application/json' \
  -d '{"email":"user@example.com","password":"example-password-123"}'

curl http://localhost:8000/api/v1/users/me \
  -H 'Authorization: Bearer YOUR_JWT'
```

### Create a tour

```bash
curl -X POST http://localhost:8000/api/v1/tours \
  -H 'Authorization: Bearer YOUR_JWT' \
  -H 'Content-Type: application/json' \
  -d '{
    "name": "Karachi Coast Explorer",
    "duration": 3,
    "maxGroupSize": 12,
    "difficulty": "easy",
    "price": 150,
    "summary": "Explore the coast over three days.",
    "imageCover": "karachi-coast.jpg",
    "startDates": ["2027-01-15T09:00:00.000Z"],
    "startLocation": {
      "type": "Point",
      "coordinates": [67.0011, 24.8607],
      "description": "Karachi"
    }
  }'
```

Image fields store strings; the API has no upload endpoint. Tour names and generated slugs have unique indexes.

### Create a review for a tour

```bash
curl -X POST http://localhost:8000/api/v1/tours/TOUR_ID/reviews/create-review \
  -H 'Authorization: Bearer YOUR_JWT' \
  -H 'Content-Type: application/json' \
  -d '{"review":"A well-organized trip.","rating":5}'
```

Use an account with the `user` role. The nested route supplies the tour ID, and the controller defaults the author to the logged-in user. A unique compound index allows one review per user/tour pair.

### Find nearby tours and calculate distances

```bash
# Tours starting within 50 kilometers of the supplied point.
curl 'http://localhost:8000/api/v1/tours/within/50/24.8607,67.0011/km'

# Distances from that point, in miles, ordered nearest first.
curl 'http://localhost:8000/api/v1/tours/distances/24.8607,67.0011/mi'
```

URLs accept `latitude,longitude`; GeoJSON documents store `[longitude, latitude]`. Use `km` or `mi`. The implementation chooses miles only for `mi` and treats every other value as kilometers; it does not yet validate coordinate ranges or the unit enum.

The radius endpoint uses `$geoWithin` with `$centerSphere`, converting the radius to radians. The distances endpoint uses `$geoNear`, converts meters to the selected unit, and returns `_id`, `name`, and `distance`. It requires the `startLocation` `2dsphere` index. Because `$geoNear` must be the first stage, the model inserts the secret-tour condition into `$geoNear.query` instead of prepending `$match`.

### Reset a forgotten password

```bash
curl -X POST http://localhost:8000/api/v1/users/forgot-password \
  -H 'Content-Type: application/json' \
  -d '{"email":"user@example.com"}'

curl -X PATCH http://localhost:8000/api/v1/users/reset-password/RESET_TOKEN \
  -H 'Content-Type: application/json' \
  -d '{"password":"new-example-password-456","confirmPassword":"new-example-password-456"}'
```

Replace `RESET_TOKEN` with the raw token from the email. The current email template omits `/api/v1/users` from its URL and names the confirmation field `passwordConfirm`; use the actual endpoint and `confirmPassword` shown above.

## Filtering, sorting, and pagination

The shared list handler supports these options for tours, reviews, and the admin user list:

| Option       | Example                            | Behavior                                      |
| ------------ | ---------------------------------- | --------------------------------------------- |
| Field filter | `difficulty=easy`                  | Filter by document fields                     |
| Comparison   | `price[gte]=100&price[lte]=500`    | Supports `gte`, `gt`, `lte`, and `lt`         |
| Sort         | `sort=price,-ratingsAverage`       | Comma-separated fields; `-` means descending  |
| Projection   | `fields=name,price,ratingsAverage` | Select fields; MongoDB normally retains `_id` |
| Page         | `page=2`                           | One-based page; defaults to `1`               |
| Limit        | `limit=10`                         | Page size; defaults to `100`                  |

Without a sort, results use `-createdAt`. Without a field selection, the query excludes `__v`. `result` counts documents on the returned page, not all matching documents.

```bash
curl --globoff \
  'http://localhost:8000/api/v1/tours?difficulty=easy&price[gte]=100&price[lte]=500&sort=price,-ratingsAverage&fields=name,price,ratingsAverage&page=1&limit=10' \
  -H 'Authorization: Bearer YOUR_JWT'
```

`--globoff` prevents curl from interpreting query-string brackets. The top-five alias overrides client `limit` and `sort` with `5` and `price,-rating`; the latter currently references `rating`, although the tour model's field is `ratingsAverage`.

## Data models and indexes

### Tour

A tour stores its name, duration, group size, difficulty, price/discount, summary, description, image references, departure dates, guides, and locations. `startLocation` and itinerary `locations` use GeoJSON points. `secretTour` defaults to `false`.

- `ratingsAverage` defaults to `4.5`; `ratingsQuantity` defaults to `0`.
- A save hook generates a lowercase slug from the name.
- `durationWeeks` is a virtual computed as `duration / 7`.
- `reviews` is a virtual relationship populated by the tour-detail handler.
- Indexes cover unique names, unique slugs, `{ price: 1, ratingsAverage: -1 }`, and the `startLocation` `2dsphere` index.

### User

A user stores a name, unique email, role, password hash, optional photo, account status, and password-change/reset metadata. Save middleware hashes passwords with bcrypt cost `12` and removes the confirmation field. Normal queries exclude passwords, the password-change timestamp, and the active flag; find middleware filters out inactive accounts.

### Review

A review stores text, a rating, author/tour references, and a creation timestamp. The `{ user: 1, tour: 1 }` unique index prevents duplicate reviews for the same pair.

`calcAverageRating(tourId)` aggregates a tour's reviews and updates the tour's stored average and count. With no reviews remaining, it restores `4.5` and `0`. Save hooks trigger recalculation after creation; paired `findOneAnd*` hooks retain the affected review before update/delete so the tour ID remains available after deletion. These recalculations currently run without being awaited by the post-hooks.

Mongoose declares the indexes when models initialize. Existing duplicates or invalid location data can prevent index creation; verify that the indexes exist when using an existing database.

## Sample data

Run the utility from `backend/`, with `backend/.env` pointing to a development database:

```bash
node dev-data/data/import-data-to-db.js --import
```

It reads `tours.json`, `reviews.json`, and `users.json` under `dev-data/data/`, then creates tours, reviews, and users in that order. Fixture IDs link the records. Other bundled JSON files are not read by this command.

Imports insert records rather than upserting them; rerunning against existing data can produce duplicate-key errors. The operation is not transactional, so failures can leave a partially imported dataset. User fixture validation is skipped, but save middleware still runs, including password hashing. Pre-hashed fixture passwords are therefore hashed again and should not be treated as known login credentials; use signup for a new test account.

To clear the configured database's three application collections:

```bash
node dev-data/data/import-data-to-db.js --delete
```

**This deletes every tour, review, and user in the configured database, including records created outside the fixtures.** Check `MONGO_DB_URL` before running it. Bulk deletion does not invoke individual review rating hooks, but this utility also deletes all tours.

## Responses and errors

Collection reads, reports, and geo searches generally return:

```json
{
  "status": "success",
  "result": 0,
  "data": []
}
```

Single-document reads and updates return `{ "status": "success", "data": { ... } }`. Creation returns HTTP `201`; ordinary successful reads and updates return `200`. Successful deletes return `204` with no response body.

Signup, login, reset-password, and update-password currently return HTTP `201` with this shape:

```json
{
  "status": "success",
  "token": "YOUR_JWT",
  "data": {
    "user": {
      "name": "Example User",
      "email": "user@example.com"
    }
  }
}
```

Expected application errors contain `status` and `message`, for example:

```json
{
  "status": "fail",
  "message": "You are not logged in. Please log in to get access."
}
```

Development responses also include the error object and stack. Production handling translates known Mongoose/JWT errors and hides unexpected internal errors behind a generic `500`. Typical application errors include `400` for invalid input, `401` for missing/invalid authentication, `403` for a disallowed role, and `404` for missing records or unmatched routes. The API rate limiter returns `429` with its configured message.

## Development and verification

Run the Vitest integration suite from `backend/`. It uses an in-memory MongoDB instance, so no external database is needed:

```bash
npm test
npx --no-install vitest run tests/integration/controllers/reviews/create-review.test.js
```

Tests that exercise HTTP routes belong in `tests/integration/`, grouped by feature and behavior; isolated logic tests belong in `tests/unit/`. Shared test setup and fixtures belong in `tests/support/`.

The application runs directly from JavaScript source. With dependencies installed, invoke the lint and syntax checks directly:

```bash
# Check formatting of the README and the recent-work source files.
npx --no-install prettier --check README.md src/controller/tour.controller.js src/controller/handlerFactory.js src/models/tourModel.js src/models/reviewModel.js src/routes/tour.routes.js

# Run the repository's ESLint configuration on the application source.
npx --no-install eslint src

# Check JavaScript syntax without starting the server or connecting to MongoDB.
node --check src/controller/tour.controller.js
node --check src/models/tourModel.js
node --check src/models/reviewModel.js
```

These checks do not verify database behavior. Manual integration checks need MongoDB, and password-reset email checks also need SMTP. Use the request examples to exercise authentication, tour creation, reviews, and both geospatial endpoints.

## Current limitations

These details reflect the implementation and matter when extending or deploying it:

- **Review authorization:** supplied author/tour references are accepted; updates and deletes check roles but not ownership. Nested write URLs do not enforce the parent tour relationship.
- **Review rating hooks:** recalculation promises are not awaited or returned. The update/delete post-hook assumes a matching review exists, so a missing ID can cause an error before the factory's intended `404`. Rating writes are not transactional with review writes.
- **Password flows:** `protect` does not select the normally hidden `passwordChangedAt` field, so its old-token invalidation check cannot reliably use that timestamp. Reset/change requests do not use signup's minimum-length Zod schema. SMTP failure cleanup assigns different field names from the stored reset-token fields.
- **Validation:** geo parameters lack numeric/range checks, pagination has no explicit bounds, and the intended tour difficulty enum is nested under `required` instead of configured as a field-level enum.
- **Tour updates:** query updates do not run the slug-generation save hook. The discount validator relies on document context and needs separate handling for query updates. Deleting a tour or user does not cascade to reviews.
- **Top-five sorting:** the alias uses `rating` instead of `ratingsAverage` for its secondary sort.
- **Runtime setup:** explicitly configure `NODE_ENV`, retain the runtime-required `slugify` package, and account for the HTTP server starting before MongoDB is ready. The generic deletion handler also logs route parameters and deleted documents.

## Author and license

Author: **Talha Arif**. `package.json` declares the **ISC** license; there is currently no standalone license file in the repository.
