<template>
  <div class="min-h-screen flex flex-col">
    <div class="flex-1 flex justify-center items-center px-4">
      <div class="w-full max-w-md p-8 bg-white rounded shadow">

        <h1 class="text-2xl font-semibold mb-6 text-center">Mot de passe oublié</h1>


        <form v-if="!success" @submit.prevent="submit" class="space-y-4">
          <input
            v-model="email"
            type="email"
            placeholder="Votre email"
            required
          />
          <button class="btn" :disabled="loading">Envoyer</button>
        </form>

        <p v-else>
          Si cet email existe, un lien de réinitialisation vous a été envoyé.
        </p>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref } from 'vue'
import authService from '../../api/services/AuthService'

const email = ref('')
const success = ref(false)
const loading = ref(false)

async function submit() {
  loading.value = true
  await authService.resetPassword(email.value)
  success.value = true
  loading.value = false
}
</script>

<style scoped>

button {
    width: 100% !important
}

</style>
