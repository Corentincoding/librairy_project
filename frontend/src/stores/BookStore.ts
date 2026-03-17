import { defineStore } from 'pinia'
import type { Book, AdminBook } from '../types/Book'
import BookService from '../api/services/BookService'

interface BookState {
  books: Book[],
  adminBooks: AdminBook[]
}

export const useBookStore = defineStore('book', {
  state: (): BookState => ({
    books: [],
    adminBooks: []
  }),

  actions: {
    async getAdminBooks() {
      const data = await BookService.getAdminBooks()
      this.adminBooks = data.map((book) => ({
        ...book,
        price: Number(book.price)
      }))
      return this.adminBooks
    },

    async getBooks() {
      const data = await BookService.getBooks()
      this.books = data.map((book) => ({
        ...book,
        price: Number(book.price),
        cover_image: book.cover_image ?? null
      }))
      return this.books
    }
  }
})
