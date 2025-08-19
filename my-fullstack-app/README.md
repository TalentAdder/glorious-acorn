# My Fullstack App (minimal Express + Mongoose)

Files added:
- `server.js` - entry point, loads env, connects to MongoDB, mounts routes.
- `models/User.js` - simple Mongoose model.
- `routes/users.js` - CRUD endpoints for users (create + list).
- `.env.example` - example environment variables.

Quick start:
1. Copy `.env.example` to `.env` and edit values.
2. Install dependencies (from workspace root):

   npm install

3. Start the server:

   npm run start

The app exposes:
- GET / -> health check
- GET /api/users -> list users
- POST /api/users -> create user { name, email }
