<template>
  <div class="min-h-screen flex flex-col">
    <div class="flex-1 flex justify-center items-center px-4">
      <div class="w-full max-w-md p-8 bg-white rounded shadow">
      <h1 class="text-2xl font-semibold mb-6 text-center">Connexion</h1>

        <form @submit.prevent="submit" class="space-y-4">
          <div class ="grid gap-2">
            <input v-model="email" type="email" placeholder="Email" class="border-2 border-brown-border rounded" required />
            <input v-model="password" type="password" placeholder="Mot de passe" class="border-2 border-brown-border rounded" required />
          </div>

          <p v-if="error" class="text-red-400 text-sm">{{ error }}</p>

          <button type="submit" class="btn">
            Se connecter
          </button>
        </form>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref } from 'vue'
import { useAuthStore } from '../../stores/AuthStore'
import { useRouter } from 'vue-router'

const email = ref('')
const password = ref('')
const error = ref<string | null>(null)

const auth = useAuthStore()
const router = useRouter()

async function submit() {
  error.value = null
  try {
    await auth.login(email.value, password.value)
    router.push('/')
  } catch (e: any) {
    console.error('LOGIN ERROR', e.response)
    error.value = e.response?.data?.error ?? 'Erreur de connexion'
  }
}
</script>
