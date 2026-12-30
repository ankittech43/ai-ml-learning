<script setup lang="ts">
import { computed, ref } from 'vue'
import { courses, getPathLessons, type PathKey } from '../data/learningContent'
import { useLearningStore } from '../stores/learning'
const store = useLearningStore()
const activeTab = ref<PathKey>(store.selectedPath as PathKey)
const pathLessons = computed(() => getPathLessons(activeTab.value))
const pathCourses = computed(() => courses.filter((course) => course.path === activeTab.value))
const progress = computed(() => Math.round(pathLessons.value.filter((item) => store.isComplete(item.slug)).length / pathLessons.value.length * 100) || 0)
function selectPath(path: PathKey) { activeTab.value = path; store.setPath(path) }
</script>
<template>
  <section class="roadmap-page page-width">
    <div class="roadmap-header"><div><div class="eyebrow">LEARNING ROADMAP</div><h1>Go from curious<br /><em>to capable.</em></h1><p class="lead">Follow a sequence built around understanding first, then practice, then real projects.</p></div><div class="roadmap-summary"><span class="summary-label">{{ activeTab.toUpperCase() }} PROGRESS</span><strong>{{ progress }}%</strong><div class="progress-track"><i :style="{ width: progress + '%' }"></i></div><small>{{ pathLessons.filter((item) => store.isComplete(item.slug)).length }} of {{ pathLessons.length }} lessons complete</small></div></div>
    <div class="path-tabs"><button v-for="tab in [{ key: 'beginner', label: 'Beginner path' }, { key: 'developer', label: 'Developer path' }, { key: 'professional', label: 'Professional path' }]" :key="tab.key" :class="{ selected: activeTab === tab.key }" @click="selectPath(tab.key as PathKey)">{{ tab.label }}</button></div>
    <div class="roadmap-layout"><aside class="roadmap-sidebar"><div class="side-title">COURSE MAP</div><RouterLink v-for="course in pathCourses" :key="course.slug" :to="`/course/${course.slug}`" class="side-active">{{ course.title }}</RouterLink><div class="sidebar-note">Your progress is saved locally. Switch paths whenever you want.</div></aside><div class="module-list"><div class="track-intro"><span class="track-number">{{ activeTab === 'professional' ? '03' : activeTab === 'developer' ? '02' : '01' }}</span><div><div class="eyebrow">{{ activeTab.toUpperCase() }} PATH</div><h2>{{ activeTab === 'beginner' ? 'Build the foundations.' : activeTab === 'developer' ? 'Ship useful AI features.' : 'Understand the systems underneath.' }}</h2><p>{{ activeTab === 'beginner' ? 'Start with Python, data preparation, and the first ML workflow.' : activeTab === 'developer' ? 'Move from APIs to RAG and safe agent workflows.' : 'Study neural networks, production operations, and AI security.' }}</p></div></div><article v-for="course in pathCourses" :key="course.slug" class="module-card"><div class="module-number">{{ String(pathCourses.indexOf(course) + 1).padStart(2, '0') }}</div><div class="module-body"><div class="module-top"><div><div class="eyebrow">COURSE · {{ course.level.toUpperCase() }}</div><h3>{{ course.title }}</h3></div><RouterLink class="module-status" :to="`/course/${course.slug}`">Open course →</RouterLink></div><p>{{ course.description }}</p><div class="lesson-list"><RouterLink v-for="item in pathLessons.filter((lesson) => lesson.courseSlug === course.slug)" :key="item.slug" class="lesson-row" :to="`/lesson/${item.slug}`"><span>{{ item.number }}</span><div>{{ item.title }}<small>{{ item.minutes }} min · {{ item.level }}</small></div><b>{{ store.isComplete(item.slug) ? '✓' : '→' }}</b></RouterLink></div></div></article></div></div>
  </section>
</template>
