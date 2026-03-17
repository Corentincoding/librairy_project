import api from "../index"
import type { Book, AdminBook } from "../../types/Book"

export default {
  async getBooks() {
    const response = await api.get<{ books: Book[] }>('/books/')
    console.log(response.data);

    return response.data.books
  },

  async getAdminBooks() {
    const response = await api.get<{ books: AdminBook[] }>('/admin/books/')
    console.log(response.data);

    return response.data.books
  },

  async getBook(id: number) {
    const response = await api.get<{ book: Book, cover_image: string | null  }>(`/books/${id}/`)
    console.log("réponse", response.data);

    return response.data
  },

  async createBook(formData: FormData) {
    const response = await api.post<Book>('/admin/books/', formData, {
      headers: { "Content-Type": "multipart/form-data" }
    })
    return response.data
  },

  async updateBook(id: number, formData: FormData) {
    const response = await api.put<Book>(`/admin/books/${id}`, formData, {
      headers: { "Content-Type": "multipart/form-data" }
    })
    return response.data
  },

  async deleteBook(id: number) {
     const response = await api.delete(`/admin/books/${id}/`)
     return response

  }
}
