<template>
  <nav class="bg-primary-blue text-white">
    <ul class="flex justify-between items-center max-w-6xl mx-auto px-4 py-4">
      <RouterLink class="text-xl font-bold" to="/">My App</RouterLink>

      <div class="flex gap-4 items-center">
        <RouterLink
          v-for="route in navigation"
          :key="route.name"
          :to="route.path"
          class="hover:opacity-70"
        >
          {{ route.label }}
        </RouterLink>

        <template v-if="isAuthenticated && user">
          <span>Hello {{ user.email }}</span>
          <RouterLink to="/cart" class="hover:opacity-80">Panier ({{ cartStore.totalItems }})</RouterLink>
          <button @click="logout">Logout</button>
        </template>
      </div>
    </ul>
  </nav>
</template>

<script setup lang="ts">
import { storeToRefs } from 'pinia'
import { useAuthStore } from '../stores/AuthStore'
import { useCartStore } from '../stores/CartStore'
import { useNavigation } from '../router/navigation'

const authStore = useAuthStore()
const cartStore = useCartStore()
const { user, isAuthenticated } = storeToRefs(authStore)

const navigation = useNavigation()

function logout() {
  authStore.logout()
}
</script>
