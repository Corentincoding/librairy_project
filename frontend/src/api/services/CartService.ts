import api from '../index'

export const CartService = {
  async getCart() {
    const res = await api.get('/cart')
    console.log(res.data);

    return res.data
  },

  async addItem(bookId: number) {
    const res = await api.post('/cart/add', { book_id: bookId })
    console.log("item add",res.data);
    return res.data
  },

  async updateItem(itemId: number, quantity: number) {
    const res = await api.patch(`/cart/item/${itemId}`, { quantity })
    console.log("item update",res.data);
    return res.data
  },

  async removeItem(itemId: number) {
    const res = await api.delete(`/cart/item/${itemId}`)
    console.log("item delete",res.data);
    return res.data
  }
}
