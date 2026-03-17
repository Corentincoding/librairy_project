<template>
  <div class="max-w-4xl mx-auto p-6">
    <h1 class="text-2xl font-bold mb-4">Mon Panier</h1>

    <div v-if="isEmpty" class="rounded-lg p-6 border border-dashed border-gray-300 text-gray-600">
      Votre panier est vide.
    </div>

    <div v-else>
      <div class="space-y-3">
        <div v-for="item in cartStore.items" :key="item.id" class="flex flex-col md:flex-row justify-between border rounded-lg p-3 gap-3">
          <div>
            <h2 class="font-semibold">{{ item.book.title }}</h2>
            <p class="text-sm text-gray-600">{{ item.book.author }}</p>
            <p class="text-sm">Prix unitaire: {{ item.unit_price }} €</p>
          </div>
          <div class="flex items-center gap-2">
            <button class="btn btn-secondary" @click="decrease(item.id)">-</button>
            <input type="number" class="w-16 border rounded px-2 py-1 text-center" min="1" :value="item.quantity" @input="changeQuantity(item.id, $event)" />
            <button class="btn btn-secondary" @click="increase(item.id)">+</button>
          </div>
          <div class="text-right">
            <p class="font-semibold">{{ (item.unit_price * item.quantity).toFixed(2) }} €</p>
            <button class="text-red-500 underline text-sm mt-1" @click="remove(item.id)">Supprimer</button>
          </div>
        </div>
      </div>

      <div class="mt-6 border-t pt-4 flex flex-col md:flex-row justify-between items-center gap-3">
        <div>
          <p class="text-lg">Total ({{ cartStore.totalItems }} article(s)): <span class="font-bold">{{ cartStore.totalPrice.toFixed(2) }} €</span></p>
        </div>
        <div class="flex gap-2">
          <button class="btn btn-secondary" @click="clearCart">Vider le panier</button>
          <button class="btn btn-primary" @click="placeOrder" :disabled="isSubmitting">
            <span v-if="isSubmitting">En cours...</span>
            <span v-else>Commander</span>
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { useCartStore } from '../../stores/CartStore'
import OrderService from '../../api/services/OrderService'
import { computed, ref } from 'vue'

const cartStore = useCartStore()
const isSubmitting = ref(false)

const isEmpty = computed(() => cartStore.isEmpty)

function increase(itemId: number) {
  const item = cartStore.items.find((i) => i.id === itemId)
  if (item) {
    cartStore.setQuantity(itemId, item.quantity + 1)
  }
}

function decrease(itemId: number) {
  const item = cartStore.items.find((i) => i.id === itemId)
  if (item) {
    cartStore.setQuantity(itemId, item.quantity - 1)
  }
}

function changeQuantity(itemId: number, event: Event) {
  const input = event.target as HTMLInputElement
  const q = Number(input.value)
  if (!Number.isFinite(q)) return
  cartStore.setQuantity(itemId, q)
}

function remove(itemId: number) {
  cartStore.removeFromCart(itemId)
}

function clearCart() {
  cartStore.clearCart()
}

async function placeOrder() {
  if (cartStore.isEmpty) return
  isSubmitting.value = true
  try {
    await OrderService.createOrder(cartStore.toOrderPayload())
    cartStore.clearCart()
    alert('Commande créée avec succès !')
  } catch (e) {
    alert('Erreur lors de création de la commande. Vérifiez le stock et réessayez.')
  } finally {
    isSubmitting.value = false
  }
}
</script>
