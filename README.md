# Zeptra API

Zeptra is a Node.js and Express REST API for managing tours and user accounts. It uses MongoDB through Mongoose and supports JWT authentication, role-based authorization, and password recovery by email.

## Requirements

- Node.js and npm
- A MongoDB connection string
- SMTP credentials to use password recovery emails

## Getting started

1. Install dependencies:

   ```bash
   npm install
   ```

2. Create a `.env` file in the project root:

   ```dotenv
   PORT=8000
   NODE_ENV=development
   MONGO_DB_URL=mongodb://127.0.0.1:27017/zeptra
   JWT_SECRET=replace-with-a-long-random-secret
   JWT_EXPIRES_IN=90d

   EMAIL_HOST=smtp.example.com
   EMAIL_PORT=587
   EMAIL_USERNAME=your-smtp-username
   EMAIL_PASSWORD=your-smtp-password
   ```

   Use values for your own MongoDB database, JWT signing secret, and SMTP provider. Keep `.env` private; it is excluded from Git.

3. Start the API:

   ```bash
   npm start
   ```

   The server listens on port `8000` by default, or on the port set by `PORT`. `npm start` runs Node's watch mode. For debugging, use `npm run start:debug`; for production-mode error responses, use `npm run start:prod`.

The API is mounted at `http://localhost:8000/api/v1`. Development mode enables request logging and detailed error responses.

## API

Unless noted otherwise, request and response bodies use JSON. Authenticated endpoints expect the JWT returned by signup or login in the `Authorization` request header using the Bearer scheme.

### Users and authentication

| Method | Path | Purpose | Access |
| --- | --- | --- | --- |
| `POST` | `/api/v1/users/signup` | Create an account and return a JWT | Public |
| `POST` | `/api/v1/users/login` | Authenticate with email and password | Public |
| `POST` | `/api/v1/users/forgot-password` | Email a time-limited password-reset token | Public |
| `PATCH` | `/api/v1/users/reset-password/:token` | Set a new password using the emailed token | Public |
| `PATCH` | `/api/v1/users/update-password` | Change the current user's password | JWT required |
| `GET` | `/api/v1/users` | List active users | Public in current routing |
| `PATCH` | `/api/v1/users/update-current-user` | Update the current user's name or email | JWT required |
| `DELETE` | `/api/v1/users/delete-current-user` | Deactivate the current user's account | JWT required |

Signup requires `name`, `email`, `password`, and `confirmPassword`; passwords must be at least eight characters. Login requires `email` and `password`. Updating a password requires `currentPassword`, `password`, and `confirmPassword`.

### Tours

| Method | Path | Purpose | Access |
| --- | --- | --- | --- |
| `GET` | `/api/v1/tours` | List tours with query options | JWT required |
| `POST` | `/api/v1/tours` | Create a tour | Public in current routing |
| `GET` | `/api/v1/tours/top-5-cheap` | List up to five tours sorted by price and rating | Public |
| `GET` | `/api/v1/tours/tour-stats` | Summarize highly rated tours | Public |
| `GET` | `/api/v1/tours/monthly-plan/:year` | Group tour start dates by month | Public |
| `GET` | `/api/v1/tours/:id` | Get a tour by ID | Public |
| `PATCH` | `/api/v1/tours/:id` | Update a tour | Admin role required |
| `DELETE` | `/api/v1/tours/:id` | Delete a tour | Admin role required |

The tour list accepts `sort`, `fields`, `page`, and `limit` query parameters, plus field filters. Comparison operators can be written as `gte`, `gt`, `lte`, or `lt` (for example, `?price[gte]=100`).

## Project structure

- `app.js` configures Express, middleware, routes, and error handling.
- `server.js` connects to MongoDB and starts the HTTP server.
- `routes/` maps URL paths and HTTP methods to controllers.
- `controller/` contains request handling, authentication, and error responses.
- `models/` defines the Mongoose user and tour schemas.
- `validation/` validates authentication request bodies.
- `utils/` contains shared errors, async handling, email, and tour-query helpers.
- `dev-data/` contains sample data and a script for importing or deleting tours.

## Sample tour data

With `MONGO_DB_URL` configured, the data script can load the bundled sample tours:

```bash
node dev-data/data/import-data-to-db.js --import
```

To delete all tour documents in the configured database:

```bash
node dev-data/data/import-data-to-db.js --delete
```

Use the delete command carefully; it removes every tour in that database.