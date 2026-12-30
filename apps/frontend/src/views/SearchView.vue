<script setup lang="ts">
import { computed, onMounted, ref, watch } from 'vue'
import { lessons as fallbackLessons } from '../data/learningContent'
import { fetchSearch } from '../services/contentApi'

type SearchItem = { type?: string; id?: number; slug?: string; title?: string; term?: string; number?: string; courseSlug?: string; course_slug?: string; moduleTitle?: string; level?: string; path?: string; category?: string }
const query = ref('')
const remote = ref<SearchItem[]>([])
const loading = ref(false)
const results = computed(() => query.value.trim() ? remote.value : fallbackLessons.slice(0, 12))
let timer: ReturnType<typeof setTimeout>

const titleFor = (item: SearchItem) => item.title || item.term || 'Learning reference'
const typeLabel = (item: SearchItem) => !item.type || item.type === 'lesson' ? 'Lesson' : item.type === 'course' ? 'Course' : item.type === 'project' ? 'Project' : item.type === 'glossary' ? 'Glossary' : 'Cheatsheet'
const routeFor = (item: SearchItem) => item.type === 'lesson' || !item.type ? `/lesson/${item.slug}` : item.type === 'course' ? `/course/${item.slug}` : item.type === 'project' ? `/project/${item.slug}` : item.type === 'glossary' ? '/glossary' : '/cheatsheets'
const contextFor = (item: SearchItem) => item.type === 'lesson' ? `${(item.courseSlug || item.course_slug || '').replace(/-/g, ' ')} · ${item.moduleTitle || 'Lesson'} · ${item.level || 'reference'}` : `${typeLabel(item)} · ${item.level || item.category || 'reference'}`

async function search() {
  clearTimeout(timer)
  if (!query.value.trim()) {
    remote.value = []
    loading.value = false
    return
  }
  timer = setTimeout(async () => {
    loading.value = true
    try { remote.value = await fetchSearch(query.value.trim()) }
    catch { remote.value = fallbackLessons.filter((item) => `${item.title} ${item.courseSlug} ${item.moduleTitle}`.toLowerCase().includes(query.value.trim().toLowerCase())) }
    finally { loading.value = false }
  }, 250)
}
onMounted(search)
watch(query, search)
</script>

<template>
  <section class="roadmap-page page-width">
    <div class="eyebrow">SEARCH THE HUB</div>
    <h1>Find your next topic.</h1>
    <input v-model="query" class="search-input" placeholder="Search Python, embeddings, backpropagation..." />
    <p v-if="loading" class="lead">Searching the learning API...</p>
    <p v-else class="search-count">{{ results.length }} results</p>
    <div class="search-results">
      <RouterLink v-for="item in results" :key="`${item.type || 'lesson'}-${item.id || item.slug}`" :to="routeFor(item)" class="search-row">
        <span>{{ item.number || typeLabel(item).slice(0, 3).toUpperCase() }}</span>
        <div><strong>{{ titleFor(item) }}</strong><small>{{ contextFor(item) }}</small></div>
        <b>→</b>
      </RouterLink>
      <div v-if="!results.length" class="empty-state">No topics found. Try “RAG”, “Python”, or “security”.</div>
    </div>
  </section>
</template>
