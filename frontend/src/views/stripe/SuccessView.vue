<template>
  <div>
    <div v-if="loading">
      <p>Chargement...</p>
    </div>

    <div v-else-if="error">
      <h1>Erreur ❌</h1>
      <p>{{ error }}</p>
    </div>

    <div v-else-if="session?.status === 'paid'">
      <h1>Paiement réussi 🎉</h1>
      <p>Merci pour votre commande</p>
    </div>

    <div v-else>
      <h1>Paiement en cours ⏳</h1>
      <p>Validation en cours...</p>
    </div>
  </div>
</template>

<script setup lang="ts">
import { onMounted, ref } from 'vue'
import { useRoute } from 'vue-router'
import api from '../../api/index'
import { useCartStore } from '../../stores/CartStore'

interface StripeSession {
  status: string
  email?: string
  amount_total?: number
  currency?: string
  order_id?: number
}

const route = useRoute()
const cartStore = useCartStore()

const session = ref<StripeSession | null>(null)
const loading = ref(true)
const error = ref<string | null>(null)

const fetchSession = async () => {
  const sessionId = route.query.session_id as string

  if (!sessionId) {
    error.value = 'Session manquante'
    loading.value = false
    return
  }

  let attempts = 0

  const interval = setInterval(async () => {
    try {
      const res = await api.get(`/stripe/session/${sessionId}`)
      session.value = res.data

      if (session.value?.status === 'paid') {
       const cart = await cartStore.fetchCart()
       console.log("cart", cart);
       
        clearInterval(interval)
      }

      if (attempts > 5) {
        clearInterval(interval)
      }

      attempts++

    } catch {
      error.value = 'Erreur lors de la récupération du paiement'
      clearInterval(interval)
    } finally {
      loading.value = false
    }
  }, 1000)
}

onMounted(fetchSession)

</script>
