// stores/cartStore.ts
import { defineStore } from 'pinia'
import { CartService } from '../api/services/CartService'

export const useCartStore = defineStore('cart', {
  state: () => ({
    cart: { items: [] as any[] }
  }),

  getters: {
    items: (state) => state.cart?.items || [],

    totalPrice: (state) =>
      state.cart?.items?.reduce((total: number, item: any) =>
        total + item.unit_price * item.quantity, 0
      ) || 0,

    isEmpty: (state) =>
      !state.cart?.items || state.cart.items.length === 0,

    totalItems: (state) =>
      state.cart?.items?.reduce((t: number, i: any) =>
        t + i.quantity, 0
      ) || 0
  },

  actions: {
    async fetchCart() {
      this.cart = await CartService.getCart()
    },

    async addToCart(bookId: number) {
      this.cart = await CartService.addItem(bookId)
    },

    async setQuantity(itemId: number, quantity: number) {
      this.cart = await CartService.updateItem(itemId, quantity)
    },

    async removeFromCart(itemId: number) {
      this.cart = await CartService.removeItem(itemId)
    },

    async clearCart() {
      for (const item of this.items) {
        await CartService.removeItem(item.id)
      }
      this.cart = await CartService.getCart()
    },

    toOrderPayload() {
      return this.items.map((item: any) => ({
        book_id: item.book.id,
        quantity: item.quantity
      }))
    }
  }
})
