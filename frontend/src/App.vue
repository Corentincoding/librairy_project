<template>
  <div >
    <NavbarComponent />
    <main >
      <router-view />
    </main>
  </div>
</template>

<script setup lang="ts">
import { onMounted } from 'vue'
import { useAuthStore } from './stores/AuthStore'
import { useCartStore } from './stores/CartStore'
import NavbarComponent from './components/NavbarComponent.vue'

const cartStore = useCartStore()

const authStore = useAuthStore()

onMounted(async () => {
  try {
    await authStore.refreshToken()
  } catch {
    authStore.logout()
  } finally {
    await cartStore.fetchCart()
  }
})
</script>

<style scoped>
</style>
