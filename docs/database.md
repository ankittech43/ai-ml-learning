# Database

MySQL 8.0+ is the only database for the learning platform. `database/schema.sql` uses `utf8mb4` and `utf8mb4_unicode_ci`, with foreign keys and indexes for paths, courses, modules, lessons, quizzes, projects, glossary, cheatsheets, and topic relations.

Use `docker compose up -d mysql`, then apply the schema and run `bun run db:seed`. The seed source is `shared/content.ts` and produces the full generated curriculum, five quiz questions per lesson, projects, glossary terms, cheatsheets, and next/previous relations.
