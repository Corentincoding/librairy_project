import { createRouter, createWebHistory } from 'vue-router'
import { appRoutes } from './appRoutes'
import { useAuthStore } from '../stores/AuthStore'

const routes = appRoutes.map(route => ({
  path: route.path,
  name: route.name,
  component: route.component,
  meta: {
    public: route.public,
    requiresAuth: route.requiresAuth,
    adminOnly: route.adminOnly
  }
}))

const router = createRouter({
  history: createWebHistory(),
  routes
})

router.beforeEach((to, _from, next) => {
  const auth = useAuthStore()

  if (!auth.isInitialized) {
    return next(false)
  }

  if (to.meta.public) return next()

  if (to.meta.requiresAuth && !auth.isAuthenticated) {
    return next({ name: 'login' })
  }

  if (to.meta.adminOnly && (!auth.user || auth.user.role !== 'admin')) {
    return next({ name: 'home' })
  }

  next()
})

export default router
