import 'dotenv/config'
import { defineConfig } from 'drizzle-kit'

export default defineConfig({ schema: './learning-api/src/db/schema.ts', out: './learning-api/drizzle', dialect: 'mysql', dbCredentials: { url: process.env.DATABASE_URL || 'mysql://root:password@localhost:3306/ai_learning_hub' } })
