# AI/ML Learning API

This is the separate backend boundary for AI/ML Learning Hub. It is intentionally independent from any DocuFlex backend.

Current routes:

- `GET /api/health`
- `GET /api/learning-paths`
- `GET /api/courses`
- `GET /api/courses/:courseSlug`
- `GET /api/lessons/:lessonSlug`
- `GET /api/search?q=embeddings`

The current implementation provides a shared-catalog fallback and MySQL/Drizzle schema. The seed script writes the catalog to MySQL without changing the REST contract.
