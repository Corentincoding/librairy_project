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
import NavbarComponent from './components/NavbarComponent.vue'

const authStore = useAuthStore()

onMounted(async () => {
  try {
    await authStore.refreshToken()
  } catch {
    authStore.logout()
  }
})
</script>

<style scoped>
</style>
