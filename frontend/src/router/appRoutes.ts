import type { Component } from 'vue'
import HomeView from '../views/HomeView.vue'
import LoginView from '../views/auth/LoginView.vue'
import SignupView from '../views/auth/SignupView.vue'
import ResetPasswordRequestView from '../views/resetPassword/ResetPasswordRequestView.vue'
import AdminView from '../views/admin/AdminView.vue'
import BookView from '../views/book/BookView.vue'

export type AppRoute = {
  name: string
  path: string
  component: Component

  // règles d’accès
  public?: boolean
  requiresAuth?: boolean
  adminOnly?: boolean

  // navigation
  showInNav?: boolean
  ifConnectedHide?: boolean
  label?: string
}

export const appRoutes: AppRoute[] = [
  {
    name: 'home',
    path: '/',
    component: HomeView,
    public: true,
    showInNav: true,
    label: 'Home'
  },
  {
    name: 'login',
    path: '/login',
    component: LoginView,
    public: true,
    showInNav: true,
    ifConnectedHide: true,
    label: 'Login'
  },
  {
    name: 'signup',
    path: '/signup',
    component: SignupView,
    public: true,
    showInNav: true,
    ifConnectedHide: true,
    label: 'Signup'
  },
  {
    name: 'reset-password',
    path: '/reset-password',
    component: ResetPasswordRequestView,
    requiresAuth: true,
    showInNav: true,
    label: 'Reset password'
  },
  {
    name: 'admin',
    path: '/admin',
    component: AdminView,
    requiresAuth: true,
    adminOnly: true,
    showInNav: true,
    label: 'Admin'
  },
  // Book routes
  {
    name: 'books',
    path: '/books',
    component: BookView,
    requiresAuth: true,
    showInNav: true,
    label: 'Books'
  }
]
