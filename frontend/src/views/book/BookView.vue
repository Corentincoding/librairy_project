<template>
  <div>
    <h1>Books</h1>
    <ul>
      <li v-for="book in bookStore.books" :key="book.id">
        <strong>{{ book.title }}</strong> — {{ book.author }} — {{ book.price }}€
      </li>
    </ul>
  </div>
</template>

<script setup lang="ts">
import { onMounted } from 'vue'
import { useBookStore } from '../../stores/BookStore'

const bookStore = useBookStore()

onMounted(async () => {
  await bookStore.getBooks()
})
</script>
