const API_URL = import.meta.env.VITE_LEARNING_API_URL || (import.meta.env.DEV ? '/learning-api' : 'http://127.0.0.1:3001/api')

export async function fetchLessonIndex(query = '') {
  const response = await fetch(`${API_URL}/search?q=${encodeURIComponent(query)}`)
  if (!response.ok) throw new Error('Unable to load learning content')
  return response.json()
}

export async function fetchCourse(courseSlug: string) {
  const response = await fetch(`${API_URL}/courses/${courseSlug}`)
  if (!response.ok) throw new Error('Course not found')
  return response.json()
}

export async function fetchLesson(lessonSlug: string) {
  const response = await fetch(`${API_URL}/lessons/${lessonSlug}`)
  if (!response.ok) throw new Error('Lesson not found')
  return response.json()
}

export async function fetchSearch(query: string) {
  const response = await fetch(`${API_URL}/search?q=${encodeURIComponent(query)}`)
  if (!response.ok) throw new Error('Search unavailable')
  return response.json()
}

export async function fetchProjects() { const response = await fetch(`${API_URL}/projects`); if (!response.ok) throw new Error('Projects unavailable'); return response.json() }
export async function fetchProject(slug: string) { const response = await fetch(`${API_URL}/projects/${slug}`); if (!response.ok) throw new Error('Project unavailable'); return response.json() }
export async function fetchGlossary() { const response = await fetch(`${API_URL}/glossary`); if (!response.ok) throw new Error('Glossary unavailable'); return response.json() }
export async function fetchCheatsheets() { const response = await fetch(`${API_URL}/cheatsheets`); if (!response.ok) throw new Error('Cheatsheets unavailable'); return response.json() }
