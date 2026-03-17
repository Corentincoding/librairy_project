<template>
  <div class="max-w-3xl mx-auto p-6 bg-white shadow rounded">

    <h2 class="text-xl font-bold mb-6">
      {{ isEdit ? "Modifier le livre" : "Ajouter un livre" }}
    </h2>

    <form @submit.prevent="submitForm" class="space-y-4">

      <input v-model="form.title" placeholder="Titre" class="input"/>

      <input v-model="form.author" placeholder="Auteur" class="input"/>

      <textarea v-model="form.description" placeholder="Description" class="input"></textarea>

      <input v-model.number="form.price" type="number" step="0.1" placeholder="Prix" class="input"/>

      <input v-model.number="form.stock" type="number" step="1" placeholder="Stock" class="input"/>

      <input v-model="form.category" placeholder="Catégorie" class="input"/>

      <label class="flex gap-2 items-center">
        <input type="checkbox" v-model="form.available">
        Disponible
      </label>

      <input
        type="file"
        accept="image/*"
        class="input"
        @change="(e) => form.image = (e.target as HTMLInputElement).files?.[0]"
      />

      <!-- Prévisualisation si image existante -->
      <img
        v-if="typeof form.image === 'string'"
        :src="form.image"
        class="h-32 object-cover rounded"
      />

      <button class="bg-blue-600 text-white px-4 py-2 rounded">
        {{ isEdit ? "Modifier" : "Créer" }}
      </button>

    </form>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted, computed } from "vue"
import { useRoute, useRouter } from "vue-router"
import BookService from "../../api/services/BookService"
import type { BookPayload } from "../../types/Book"

const route = useRoute()
const router = useRouter()

const bookId = route.params.id

const isEdit = computed(() => !!bookId)

const form = ref<BookPayload>({
  title: "",
  author: "",
  description: "",
  price: 0,
  stock: 0,
  category: "",
  available: true,
  image: undefined
})

const submitForm = async () => {
  try {
    const formData = new FormData()

    formData.append("book[title]", form.value.title)
    formData.append("book[author]", form.value.author)
    formData.append("book[description]", form.value.description)
    formData.append("book[price]", form.value.price.toString())
    formData.append("book[stock]", form.value.stock.toString())
    formData.append("book[category]", form.value.category)
    formData.append("book[available]", form.value.available ? "1" : "0")

    if (form.value.image instanceof File) {
      formData.append("book[cover_image]", form.value.image)
    }

    if (isEdit.value) {
      await BookService.updateBook(Number(bookId), formData)
    } else {
      await BookService.createBook(formData)
    }

    router.push("/admin/books")
  } catch (error) {
    console.error("Erreur :", error)
  }
}



onMounted(async () => {

  if (isEdit.value) {
    const response = await BookService.getBook(Number(bookId))
    form.value = response.book
  }

})


</script>

<style>
.input {
  width: 100%;
  border: 1px solid #ddd;
  padding: 8px;
  border-radius: 6px;
}
</style>
