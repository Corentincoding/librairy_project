import { defineStore } from 'pinia'
import type { Book } from '../types/Book'
import BookService from '../api/modules/BookService'

interface BookState {
  books: Book[],
}

export const useBookStore = defineStore('book', {
  state: (): BookState => ({
    books: [],
  }),

  actions: {
    async getBooks() {
      const data = await BookService.getBooks()
      this.books = data
    }
  }

})
