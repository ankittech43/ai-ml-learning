import { Elysia } from 'elysia'
import { cors } from '@elysiajs/cors'

const lessons = [
  { slug: 'intro-python', title: 'What is Python?', level: 'beginner', estimatedMinutes: 10, module: 'Python Basics', summary: 'A friendly introduction to the language used throughout AI and data work.' },
  { slug: 'python-variables', title: 'Variables and data types', level: 'beginner', estimatedMinutes: 12, module: 'Python Basics', summary: 'Store values and understand the basic types Python works with.' },
]

const app = new Elysia()
  .use(cors())
  .get('/api/health', () => ({ status: 'ok', service: 'ai-ml-learning-hub-api' }))
  .get('/api/learning-paths', () => [{ slug: 'beginner', title: 'Beginner Path', description: 'Start from zero with practical, step-by-step foundations.', level: 'beginner' }])
  .get('/api/courses', () => [{ slug: 'python-for-ai-ml', title: 'Python for AI/ML', level: 'beginner', lessonCount: lessons.length }])
  .get('/api/lessons/:slug', ({ params, set }) => { const lesson = lessons.find((item) => item.slug === params.slug); if (!lesson) { set.status = 404; return { error: 'Lesson not found' } }; return lesson })
  .get('/api/search', ({ query }) => { const q = String(query.q ?? '').toLowerCase(); return lessons.filter((lesson) => `${lesson.title} ${lesson.module}`.toLowerCase().includes(q)) })
  .listen({ hostname: '127.0.0.1', port: Number(process.env.PORT ?? 3000) })

console.log(`AI/ML Learning Hub API running at ${app.server?.hostname}:${app.server?.port}`)
