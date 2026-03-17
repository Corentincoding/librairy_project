import api from '../index'
import type {
  AuthResponse,
  RefreshResponse
} from '../types'

export default {
  async login(email: string, password: string) {
    const res = await api
      .post<AuthResponse>('/auth/login', {
        email,
        password
      })
    return res.data
  },

  async signup(email: string, password: string) {
    const res = await api
      .post<AuthResponse>('/auth/signup', {
        user: { email, password }
      })
    return res.data
  },

  logout() {
    return api.delete<void>('/auth/logout')
  },

  async refresh() {
    const res = await api.post<RefreshResponse>('/auth/refresh')
    return res.data
  },

  resetPassword(email: string) {
    return api.post<void>('/auth/reset_password', { email })
  },

  resetPasswordConfirm(token: string, password: string) {
    return api.post<void>('/auth/reset_password/confirm', {
      token,
      password
    })
  }
}
