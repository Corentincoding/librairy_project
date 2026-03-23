import api from '../index'

type OrderItemPayload = {
  book_id: number
  quantity: number
}

export default {

  async createOrder(items: OrderItemPayload[]) {
    const response = await api.post('/orders', { order: { items } })
      window.location.href = response.data.checkout_url
  },
  async getOrders() {
    const response = await api.get('/orders')
    return response.data
  }
}
