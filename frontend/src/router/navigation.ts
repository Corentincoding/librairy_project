// src/router/navigation.ts
import { appRoutes } from './appRoutes'
import { useAuthStore } from '../stores/AuthStore'
import { computed } from 'vue'

export function useNavigation() {
  const auth = useAuthStore()

  // ajouter un computed permet de recalculer les routes à afficher en fonction du auth du user dans le store
  return computed(() =>
    appRoutes.filter(route => {
    // pas dans la nav
    if (!route.showInNav) return false

    // cachée si connecté (login / signup)
    if (route.ifConnectedHide && auth.isAuthenticated) {
      return false
    }

    // admin only
    if (route.adminOnly && auth.user?.role !== 'admin') {
      return false
    }

    // nécessite auth
    if (route.requiresAuth && !auth.isAuthenticated) {
      return false
    }

    // publique (guest ou connecté)
    if (route.public) {
      return true
    }

    return true
  }))
}
