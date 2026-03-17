<template>
  <div class="min-h-screen flex flex-col">
    <div class="flex-1 flex justify-center items-center px-4">
      <div class="w-full max-w-md p-8 bg-white rounded shadow">
        <h1 class="text-2xl font-semibold mb-6 text-center">Nouveau mot de passe</h1>

        <form v-if="!success" @submit.prevent="submit" class="space-y-4">
          <div class ="grid gap-2">
            <input
              v-model="password"
              type="password"
              placeholder="Nouveau mot de passe"
              class="border-2 border-brown-border rounded"
              required
            />

            <input
              v-model="passwordConfirm"
              type="password"
              placeholder="Confirmation"
              class="border-2 border-brown-border rounded"
              required
            />
          </div>
          <p v-if="error" class="error">{{ error }}</p>

          <button :disabled="loading">Valider</button>
        </form>

        <p v-else>
          Mot de passe mis à jour. Redirection vers la connexion…
        </p>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import authService from '../../api/services/AuthService'
const route = useRoute()
const router = useRouter()

const token = route.query.token as string | undefined

const password = ref('')
const passwordConfirm = ref('')
const error = ref<string | null>(null)
const success = ref(false)
const loading = ref(false)

async function submit() {
  error.value = null

  if (!token) {
    error.value = 'Token manquant'
    return
  }

  if (password.value !== passwordConfirm.value) {
    error.value = 'Les mots de passe ne correspondent pas'
    return
  }

  loading.value = true

  try {
    await authService.resetPasswordConfirm(token, password.value)
    success.value = true

    // redirection après succès
    setTimeout(() => router.push('/login'), 2000)
  } catch (e: any) {
    error.value =
      e.response?.data?.error ?? 'Lien invalide ou expiré'
  } finally {
    loading.value = false
  }
}
</script>
