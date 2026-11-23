# Zeptra

Zeptra is a monorepo containing a Node.js/Express API and a Flutter application. The two apps have separate dependencies and run commands; the API currently provides tours, user accounts, and reviews.

## Repository layout

```text
Zeptra/
├── backend/
│   ├── src/                 # API entry points, routes, models, and helpers
│   ├── dev-data/            # Fixtures and database import utility
│   ├── public/              # Bundled backend assets
│   ├── package.json
│   └── .env                 # Local backend configuration (not tracked)
├── frontend/
│   ├── lib/                 # Flutter application source
│   ├── test/                # Flutter tests
│   └── pubspec.yaml
└── .gitignore               # Shared ignore rules for both apps
```

## Backend

Requires Node.js and npm. Set up the backend environment in `backend/.env` (see [backend/README.md](backend/README.md) for required variables and API details), then run:

```bash
cd backend
npm ci
npm start
```

The API listens on port `8000` by default, with its versioned routes under `http://localhost:8000/api/v1`.

## Frontend

Requires the Flutter SDK. From the repository root:

```bash
cd frontend
flutter pub get
flutter run
```

## Git ignore

The repository-root `.gitignore` covers both apps, including `.env` files, Node dependencies, Flutter-generated files, and platform build output. Keep local secrets in `backend/.env` or `frontend/.env`; commit only example templates such as `.env.example`.
