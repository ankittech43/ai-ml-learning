import { createApp } from 'vue'
import { createRouter, createWebHistory } from 'vue-router'
import { createPinia } from 'pinia'
import App from './App.vue'
import './styles.css'

const router = createRouter({
  history: createWebHistory(),
  routes: [
    { path: '/', component: () => import('./views/HomeView.vue') },
    { path: '/roadmap', component: () => import('./views/RoadmapView.vue') },
    { path: '/course/:courseSlug', component: () => import('./views/CourseView.vue') },
    { path: '/module/:moduleSlug', component: () => import('./views/ModuleView.vue') },
    { path: '/lesson/intro-python', redirect: '/lesson/python-introduction' },
    { path: '/lesson/:lessonSlug', component: () => import('./views/LessonView.vue') },
    { path: '/lesson/:lessonSlug/practice', component: () => import('./views/PracticeView.vue') },
    { path: '/lesson/:lessonSlug/quiz', component: () => import('./views/QuizView.vue') },
    { path: '/projects', component: () => import('./views/ProjectsView.vue') },
    { path: '/project/:projectSlug', component: () => import('./views/ProjectView.vue') },
    { path: '/glossary', component: () => import('./views/LibraryView.vue') },
    { path: '/cheatsheets', component: () => import('./views/LibraryView.vue') },
    { path: '/search', component: () => import('./views/SearchView.vue') },
    { path: '/progress', component: () => import('./views/ProgressView.vue') },
    { path: '/team-plan', component: () => import('./views/TeamPlanView.vue') },
  ],
})

createApp(App).use(createPinia()).use(router).mount('#app')
