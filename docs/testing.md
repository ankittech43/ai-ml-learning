# Testing and audit

Run `npm --prefix apps/frontend run build` for the frontend compile gate. Run `bun run db:seed` after MySQL is available to validate the database path. The API health audit is:

```text
GET http://127.0.0.1:3001/health
GET http://127.0.0.1:3001/health/ready
```

Browser checks should cover path switching, stable lesson URLs, dynamic progress, practice output, quiz feedback, projects, search, glossary, cheatsheets, dark mode, and mobile layout.
