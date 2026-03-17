import { defineStore } from 'pinia'
import authService from '../api/services/AuthService'
import { decodeJwt } from '../utils/Jwt'
import type { JwtPayload } from '../types/Jwt'
import router from '../router'

interface AuthState {
  accessToken: string | null,
  user: JwtPayload | null,
  isInitialized: boolean
}

export const useAuthStore = defineStore('auth', {
  state: (): AuthState => ({
    accessToken: null,
    user: null,
    isInitialized: false,
  }),
  // un getter est une valeur dérivée du state, calculé automatiquement et synchronisée.
  // équivalent au computed dans un store
  // c'est une propriété calculée qui dépend du state et qui est mise à jour automatiquement lorsque le state change
  getters: {
    isAuthenticated: (state) => !!state.accessToken,
  },

  actions: {
    // Permet de mettre à jour le token et les infos utilisateur à partir d'un token JWT
     setSession(token: string) {
      try {
        this.accessToken = token
        this.user = decodeJwt(token)

      } catch (error) {
        return JSON.stringify({ error: 'erreur lors de la connexion', message: error instanceof Error ? error.message : 'Unknown error' })
      }
    },

    // Le store encapsule les appels à l'API d'authentification et met à jour le token et les infos utilisateur en conséquence
    async login(email: string, password: string) {
      const { access_token } = await authService.login(email, password)
      this.setSession(access_token)
    },

    async signup(email: string, password: string) {
      const { access_token } = await authService.signup(email, password)
      this.accessToken = access_token
    },

    async refreshToken() {
      try {
        const { access_token } = await authService.refresh()
        this.setSession(access_token)
      } catch {
        this.accessToken = null
        this.user = null
      } finally {
        this.isInitialized = true
      }
    },

    async logout() {
      if (this.accessToken) {
        try {
          await authService.logout()
        } catch (error) {
          console.error('Logout failed:', error)
        }
      }
        this.accessToken = null
        this.user = null
        router.push({name: "home"})
    }
  }
})
