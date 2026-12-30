import { describe, expect, test } from 'bun:test'
import { courses, lessons, projects, glossary, cheatsheets } from '../../shared/content'

describe('learning catalog audit', () => {
  test('meets curriculum minimums', () => { expect(courses.length).toBeGreaterThanOrEqual(14); expect(lessons.length).toBeGreaterThanOrEqual(100); expect(projects.length).toBeGreaterThanOrEqual(15) })
  test('lesson slugs and content are complete', () => { expect(new Set(lessons.map((item) => item.slug)).size).toBe(lessons.length); for (const item of lessons) { expect(item.title.length).toBeGreaterThan(2); expect(item.technical.length).toBeGreaterThan(10); expect(item.workplace.length).toBeGreaterThan(10); expect(item.code.length).toBeGreaterThan(2); expect(item.practice.prompt.length).toBeGreaterThan(10); expect(item.quiz.length).toBeGreaterThanOrEqual(5) } })
  test('reference libraries are populated', () => { expect(glossary.length).toBeGreaterThanOrEqual(20); expect(cheatsheets.length).toBeGreaterThanOrEqual(10) })
})
