<template>
  <div v-if="!book" class="text-center py-20">
    Chargement...
  </div>
  <div class="max-w-6xl mx-auto p-6" v-if="book">

    <div class="grid md:grid-cols-2 gap-10">

      <!-- IMAGE -->
      <div class="rounded-lg flex items-center justify-center h-96 bg-gray-100">
        <img
          v-if="book.cover_image"
          :src="book.cover_image"
          class="h-full w-full object-contain p-4"
        />
      </div>

      <!-- INFOS -->
      <div class="flex flex-col gap-4">

        <h1 class="text-3xl font-bold">
          {{ book.title }}
        </h1>

        <p class="text-gray-600">
          {{ book.author }}
        </p>

        <span class="text-sm bg-gray-200 px-2 py-1 rounded w-fit">
          {{ book.category }}
        </span>

        <p class="text-2xl font-semibold text-blue-600">
          {{ book.price }} €
        </p>

        <p>
          Stock :
          <span
            :class="book.stock > 0 ? 'text-green-600' : 'text-red-600'"
          >
            {{ book.stock > 0 ? 'Disponible' : 'Rupture' }}
          </span>
        </p>

        <button class="btn w-auto" @click="addToCart()">
          Ajouter au panier
        </button>

      </div>

    </div>

    <!-- DESCRIPTION -->

    <div class="mt-10">

      <h2 class="text-xl font-semibold mb-4">
        Description
      </h2>

      <p class="text-gray-700 leading-relaxed">
        {{ book.description }}
      </p>

    </div>

  </div>
</template>

<script setup lang="ts">
import BookService from '../../api/services/BookService'
import { onMounted, ref } from 'vue'
import { useRoute } from 'vue-router'
import { useCartStore } from '../../stores/CartStore'
import type { Book } from '../../types/Book'

const book = ref<Book | null>(null)
const cartStore = useCartStore()

const addToCart = async () => {
  if (!book.value) return
  await cartStore.addToCart(book.value.id)
}

const route = useRoute()
const bookId = route.params.id

onMounted(async () => {
  const response = await BookService.getBook(Number(bookId))
  book.value = {
    ...response.book,
    cover_image: response.cover_image
  }
})
</script>
