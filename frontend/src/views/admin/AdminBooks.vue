<template>
  <div class="min-h-screen bg-gray-50 py-10">

    <div class="max-w-6xl mx-auto px-6">
       <div class="flex justify-between items-center mb-6">
          <h1 class="text-2xl font-bold">Gestion des livres</h1>

          <button
            @click="$router.push('/admin/books/new')"
            class="btn-small"
          >
            Ajouter un livre
          </button>
        </div>

      <div class="overflow-x-auto bg-white shadow rounded-lg">

        <table class="min-w-full border border-gray-200">

          <thead class="bg-gray-100">
            <tr>
              <th
                v-for="column in columns"
                :key="column"
                class="px-4 py-3 text-left text-sm font-semibold border-b"
                @click="sortBy(column)"
              >
                <div class="flex items-center gap-1">
                  {{ column }}
                  <!-- Icône tri actif -->
                  <span v-if="sortColumn === column">
                    <svg v-if="sortOrder === 'asc'" xmlns="http://www.w3.org/2000/svg" width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                      <polyline points="18 15 12 9 6 15"/>
                    </svg>
                    <svg v-else xmlns="http://www.w3.org/2000/svg" width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                      <polyline points="6 9 12 15 18 9"/>
                    </svg>
                  </span>
                  <!-- Icône neutre si colonne non triée -->
                  <span v-else class="text-gray-300">
                    <svg xmlns="http://www.w3.org/2000/svg" width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                      <polyline points="18 15 12 9 6 15"/>
                    </svg>
                  </span>
                </div>
              </th>

              <th class="px-4 py-3 text-left text-sm font-semibold border-b">
                Actions
              </th>
            </tr>
          </thead>

          <tbody>

            <tr
              v-for="book in sortedBooks"
              :key="book.id"
              class="hover:bg-gray-50"
            >
              <td
                v-for="column in columns"
                :key="column"
                class="px-4 py-3 border-b"
              >

                <!-- description scrollable -->
                <div
                  v-if="column === 'description'"
                  class="max-h-24 overflow-y-auto pr-2"
                >
                  {{ book[column] }}
                </div>

                <span v-else>
                  {{ book[column] }}
                </span>

              </td>

              <td class="px-4 py-3 border-b">
                <div class="flex gap-3">

                  <!-- Modifier -->
                  <button
                    @click="editBook(book)"
                    class="text-blue-500 hover:text-blue-700"
                    title="Modifier"
                  >
                    <svg
                      xmlns="http://www.w3.org/2000/svg"
                      class="w-5 h-5"
                      fill="none"
                      viewBox="0 0 24 24"
                      stroke="currentColor"
                    >
                      <path
                        stroke-linecap="round"
                        stroke-linejoin="round"
                        stroke-width="2"
                        d="M11 5h2m-1-1v2m6.586 2.586a2 2 0 010 2.828l-8.95 8.95a2 2 0 01-.878.513l-4 1a1 1 0 01-1.213-1.213l1-4a2 2 0 01.513-.878l8.95-8.95a2 2 0 012.828 0z"
                      />
                    </svg>
                  </button>

                  <!-- Supprimer -->
                  <button
                    @click="deleteBook(book.id)"
                    class="text-red-500 hover:text-red-700"
                    title="Supprimer"
                  >
                    <svg
                      xmlns="http://www.w3.org/2000/svg"
                      class="w-5 h-5"
                      fill="none"
                      viewBox="0 0 24 24"
                      stroke="currentColor"
                    >
                      <path
                        stroke-linecap="round"
                        stroke-linejoin="round"
                        stroke-width="2"
                        d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6M9 7V4a1 1 0 011-1h4a1 1 0 011 1v3m-7 0h8"
                      />
                    </svg>
                  </button>
                </div>
              </td>
            </tr>
          </tbody>
        </table>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { computed, onMounted, ref } from 'vue'
import { useBookStore } from '../../stores/BookStore'
import { storeToRefs } from 'pinia'
import type { AdminBook } from '../../types/Book'
import BookService from '../../api/services/BookService'
import { useRouter } from "vue-router"

const router = useRouter()
const bookStore = useBookStore()
const bookService = BookService
const { adminBooks  } = storeToRefs(bookStore)
const sortColumn = ref<keyof AdminBook | null>(null)
const sortOrder = ref<'asc' | 'desc'>('asc')

const columns = computed<(keyof AdminBook)[]>(() => {
  const firstBook = adminBooks.value[0]
  if (!firstBook) return []
  return Object.keys(firstBook) as (keyof AdminBook)[]
})

function sortBy(column: keyof AdminBook) {
  if (sortColumn.value === column) {
    // Inverse l'ordre si même colonne
    sortOrder.value = sortOrder.value === 'asc' ? 'desc' : 'asc'
  } else {
    sortColumn.value = column
    sortOrder.value = 'asc'
  }
}

const sortedBooks = computed(() => {
  if (!sortColumn.value) return adminBooks.value

  return [...adminBooks.value].sort((a, b) => {
    const valA = a[sortColumn.value!]
    const valB = b[sortColumn.value!]

    if (valA == null) return 1
    if (valB == null) return -1

    if (typeof valA === 'string' && typeof valB === 'string') {
      return sortOrder.value === 'asc'
        ? valA.localeCompare(valB)
        : valB.localeCompare(valA)
    }

    if (typeof valA === 'number' && typeof valB === 'number') {
      return sortOrder.value === 'asc' ? valA - valB : valB - valA
    }

    return 0
  })
})

const editBook = (book: AdminBook) => {
   router.push(`/admin/books/${book.id}/edit`)
}

const deleteBook = async (id: number) => {

  try {
    await bookService.deleteBook(id)
    adminBooks.value = adminBooks.value.filter(book => book.id !== id)
    console.log('Livre supprimé')
  } catch (error) {
    console.error('Erreur suppression :', error)
  }
}

onMounted(() => {
  bookStore.getAdminBooks()
})
</script>
