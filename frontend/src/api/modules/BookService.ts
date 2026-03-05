import api from "../index"
import type { Book } from "../../types/Book"

export default {
  async getBooks() {
    const response = await api.get<Book[]>('/books/')
    console.log(response.data)
    return response.data
  },

  async getBook(id: number) {
    const response =await api.get<Book>(`/books/${id}/`)
    return response.data
  },

  async createBook(book: Book) {
    const response =await api.post<Book>('/admin/books/', book)
    return response.data
  },

  async updateBook(id: number, book: Book) {
    const response = await api.put<Book>(`/admin/books/${id}/`, book)
    return response.data
  },

  async deleteBook(id: number) {
    await api.delete(`/admin/books/${id}/`)
  }
}
