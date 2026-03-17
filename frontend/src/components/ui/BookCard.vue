<template>
  <div class="bg-white rounded-xl shadow p-4 flex flex-col gap-3">
    <!-- Image -->
    <div class="relative">
      <span
        v-if="!book.available"
        class="absolute top-2 left-2 bg-red-500 text-white text-xs px-2 py-1 rounded"
      >
        Rupture
      </span>
      <div class="h-48 bg-gray-100 rounded-lg flex items-center justify-center">
        <img
          v-if="book.cover_image"
          :src="book.cover_image"
          :alt="book.title"
          class="h-full w-full object-contain p-2 rounded-lg"
        />
        <span v-else class="text-gray-400 text-sm">Pas d'image</span>
      </div>
    </div>
    <!-- Infos -->
    <h2 class="text-lg font-bold">{{ book.title }}</h2>
    <p class="text-sm text-gray-600">{{ book.author }}</p>
    <p class="text-gray-700 text-sm line-clamp-3">
      {{ book.description }}
    </p>

    <!-- Footer -->
    <div class="flex justify-between items-center mt-auto">
      <span class="font-semibold text-blue-600">
        {{ book.price }} €
      </span>

      <div class="flex gap-2">

        <!-- Voir -->
        <BaseButton :to="`/books/${book.id}`" variant="primary">
          Voir
        </BaseButton>

        <!-- Ajouter au panier -->
        <button
          class="btn w-auto flex items-center gap-1"
          @click="addToCart"
          :disabled="!book.available"
        >
          Ajouter au panier
        </button>

      </div>
    </div>

  </div>
</template>

<script setup lang="ts">
import BaseButton from '../ui/BaseButton.vue'
import { useCartStore } from '../../stores/CartStore';
import type { Book } from '../../types/Book'

// Props
const props = defineProps<{
  book: Book
}>()

// Store
const cartStore = useCartStore()

// Ajouter au panier
const addToCart = async () => {
  await cartStore.addToCart(props.book.id)
}
</script>
