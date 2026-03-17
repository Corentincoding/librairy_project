<template>
  <div class="max-w-6xl mx-auto p-6">
    <h1 class="text-2xl font-bold mb-6">Catalogue</h1>

    <!-- Barre de recherche -->
    <input
      v-model="searchQuery"
      type="text"
      placeholder="Rechercher un titre ou un auteur..."
      class="w-full border rounded-xl px-4 py-2 mb-4"
    />

    <!-- Filtres par catégorie -->
    <div class="flex gap-2 mb-6">
      <button
        v-for="category in categories"
        :key="category"
        @click="selectedCategory = selectedCategory === category ? 'Tous' : category"
        class="btn"
        :class="selectedCategory === category ? 'opacity-100 shadow-md' : 'opacity-60'"
      >
        {{ category }}
      </button>
    </div>

    <!-- Résultat -->
    <p class="text-sm text-gray-500 mb-4">
      {{ filteredBooks.length }} livre(s) trouvé(s)
    </p>

    <!-- Grille de livres -->
    <div
      v-if="filteredBooks.length"
      class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6"
    >
      <BookCard
        v-for="book in filteredBooks"
        :key="book.id"
        :book="book"
      />
    </div>

    <p v-else class="text-center text-gray-400 mt-12">
      Aucun livre ne correspond à votre recherche.
    </p>
  </div>
</template>

<script setup lang="ts">
import { onMounted, ref, computed } from 'vue'
import { useBookStore } from '../../stores/BookStore'
import BookCard from '../../components/ui/BookCard.vue'

const bookStore = useBookStore()
const searchQuery = ref('')
const selectedCategory = ref('Tous')

const categories = computed(() => {
  const cats = bookStore.books.map(book => book.category)
  return ['Tous', ...new Set(cats)]
})

const filteredBooks = computed(() => {
  return bookStore.books.filter(book => {
    const matchesSearch = book.title.toLowerCase().includes(searchQuery.value.toLowerCase())
      || book.author.toLowerCase().includes(searchQuery.value.toLowerCase())

    const matchesCategory = selectedCategory.value === 'Tous'
      || book.category === selectedCategory.value

    return matchesSearch && matchesCategory
  })
})

onMounted(() => {
  bookStore.getBooks()
})
</script>
