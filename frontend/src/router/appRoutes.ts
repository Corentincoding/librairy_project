import type { Component } from 'vue'
import HomeView from '../views/HomeView.vue'
import LoginView from '../views/auth/LoginView.vue'
import SignupView from '../views/auth/SignupView.vue'
import ResetPasswordRequestView from '../views/resetPassword/ResetPasswordRequestView.vue'
import AdminView from '../views/admin/AdminBooks.vue'
import BookView from '../views/book/BooksView.vue'
import BookDetails from '../views/book/BookDetails.vue'
import AdminBookForm from '../views/admin/AdminBookForm.vue'
import CartView from '../views/cart/CartView.vue'
import SuccessView from '../views/stripe/SuccessView.vue'
import CancelView from '../views/stripe/CancelView.vue'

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
  // Admin
  {
    name: 'admin',
    path: '/admin',
    component: AdminView,
    requiresAuth: true,
    adminOnly: true,
    showInNav: true,
    label: 'Admin'
  },
  {
    name: "admin-form-new-book",
    path: "/admin/books/new",
    component: AdminBookForm,
    requiresAuth: true,
    adminOnly: true,
    label: "Create book"
  },
  {
    name: "admin-form-edit",
    path: "/admin/books/:id/edit",
    component: AdminBookForm,
    requiresAuth: true,
    adminOnly: true,
    label: "Edit book"

  },
  // Book routes
  {
    name: 'books',
    path: '/books',
    component: BookView,
    requiresAuth: true,
    showInNav: true,
    label: 'Books'
  },
  {
    name: 'book',
    path: '/books/:id',
    component: BookDetails,
    requiresAuth: true,
    label: 'Book'
  },
  // Cart routes
   {
    name: 'cart',
    path: '/cart',
    component: CartView,
    requiresAuth: true,
    label: 'Panier'
  },
  // Stripe routes
  {
    path: '/success',
    name: 'success',
    component: SuccessView
  },
  {
    path: '/cancel',
    name: 'cancel',
    component: CancelView
  }
]
