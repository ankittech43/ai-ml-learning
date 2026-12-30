import { computed, ref } from 'vue'
import { defineStore } from 'pinia'
import { lessons } from '../data/learningContent'

const STORAGE_KEY = 'ai-learning-hub-progress'
const initial = () => { try { return JSON.parse(localStorage.getItem(STORAGE_KEY) || '{}') as Record<string, any> } catch { return {} } }
const saved = initial()

export const useLearningStore = defineStore('learning', () => {
  const completed = ref<string[]>(saved.completedLessonIds || [])
  const scores = ref<Record<string, number>>(saved.quizAttempts || {})
  const bookmarks = ref<string[]>(saved.bookmarks || [])
  const notes = ref<Record<string, string>>(saved.notes || {})
  const selectedPath = ref(saved.selectedPath || 'beginner')
  const completionCount = computed(() => completed.value.length)
  const percent = computed(() => Math.round((completionCount.value / lessons.length) * 100))
  const isComplete = (slug: string) => completed.value.includes(slug)
  const markComplete = (slug: string) => { if (!completed.value.includes(slug)) completed.value.push(slug); persist() }
  const toggleBookmark = (slug: string) => { bookmarks.value = bookmarks.value.includes(slug) ? bookmarks.value.filter((item) => item !== slug) : [...bookmarks.value, slug]; persist() }
  const saveScore = (slug: string, score: number) => { scores.value[slug] = score; persist() }
  const saveNote = (slug: string, note: string) => { notes.value[slug] = note; persist() }
  const deleteNote = (slug: string) => { delete notes.value[slug]; persist() }
  const setPath = (path: string) => { selectedPath.value = path; persist() }
  const persist = () => localStorage.setItem(STORAGE_KEY, JSON.stringify({ completedLessonIds: completed.value, currentLessonId: completed.value[completed.value.length - 1] || null, selectedPath: selectedPath.value, bookmarks: bookmarks.value, notes: notes.value, quizAttempts: scores.value, darkMode: document.documentElement.dataset.theme === 'dark' }))
  const reset = () => { completed.value = []; scores.value = {}; bookmarks.value = []; notes.value = {}; persist() }
  return { completed, scores, bookmarks, notes, selectedPath, completionCount, percent, isComplete, markComplete, toggleBookmark, saveScore, saveNote, deleteNote, setPath, reset }
})
