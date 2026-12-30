<script setup lang="ts">
import { computed } from 'vue'
import { useRoute } from 'vue-router'

const route = useRoute()
const isDark = computed(() => document.documentElement.dataset.theme === 'dark')
function toggleTheme() {
  document.documentElement.dataset.theme = isDark.value ? 'light' : 'dark'
  localStorage.setItem('theme', document.documentElement.dataset.theme)
}
</script>

<template>
  <div class="app-shell">
    <header class="topbar">
      <RouterLink to="/" class="brand"><span class="brand-mark">AI</span><span>Learning Hub</span></RouterLink>
      <nav class="topnav">
        <RouterLink to="/roadmap" :class="{ active: route.path === '/roadmap' }">Roadmap</RouterLink>
        <RouterLink to="/projects" :class="{ active: route.path.startsWith('/project') }">Projects</RouterLink>
        <RouterLink to="/progress" :class="{ active: route.path === '/progress' }">Progress</RouterLink>
        <RouterLink to="/search">Search</RouterLink>
      </nav>
      <button class="theme-button" type="button" @click="toggleTheme">{{ isDark ? '☀ Light' : '◐ Dark' }}</button>
    </header>
    <main><RouterView /></main>
    <footer class="footer">Learn the idea. Practice the skill. Build something useful.</footer>
  </div>
</template>
