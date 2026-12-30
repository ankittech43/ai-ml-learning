# AI/ML Learning Hub Architecture

The Vue application in `apps/frontend` is the learning UI. `learning-api` is a separate Bun/Elysia service and is not connected to the DocuFlex backend. The shared catalog in `shared/content.ts` is the development fallback and seed source; production reads the same shape from MySQL through repositories.

Anonymous learner state stays in LocalStorage. Course content, quizzes, projects, glossary terms, and cheatsheets belong in MySQL. The API uses stable slugs for URLs and stable numeric IDs for progress and relations.
