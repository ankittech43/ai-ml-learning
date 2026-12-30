# AI/ML Learning Hub

An extensible, practical AI/ML learning platform built with Vue 3, Bun, Elysia, TypeScript, and MySQL.

## Current status

The current learning platform includes:

- Responsive learning hub home page
- Beginner roadmap
- Reusable lesson view
- Local lesson completion state
- Dark mode preference
- Initial Bun/Elysia API routes
- 16 curriculum courses across Beginner, Developer, and Professional paths
- 300+ generated, uniquely slugs lessons from a shared catalog
- Five quiz questions per lesson
- Separate `learning-api` service on port 3001
- MySQL schema, Docker setup, and seed script

The database and full content packages are the next implementation milestone.

## Run locally

Install dependencies from the project root:

```bash
bun install
```

Start the frontend:

```bash
bun run dev:frontend
```

Start the learning API in another terminal:

```bash
bun run dev:learning-api
```

The frontend runs on `http://127.0.0.1:5174` and the learning API runs on `http://127.0.0.1:3001`.

Start MySQL with `docker compose up -d mysql`, then run `bun run db:seed`.
