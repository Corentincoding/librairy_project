import { createApp } from 'vue'
import { createPinia } from 'pinia'
import router from './router'
import App from './App.vue'
import './style.css'
import { useAuthStore } from './stores/AuthStore'

const app = createApp(App)
const pinia = createPinia()

app.use(pinia)

// Tente de restaurer la session AVANT le premier rendu
const authStore = useAuthStore()
authStore.refreshToken().finally(() => {
  app.use(router)
  app.mount('#app')
})
