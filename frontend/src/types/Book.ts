export type Book = {
  id: number,
  title: string,
  description: string,
  author: string,
  price: number,
  stock: number,
  category: string,
  available: boolean,
  cover_image: string | null
}

export type BookPayload = {
  title: string
  description: string
  author: string
  price: number
  stock: number
  category: string
  available: boolean,
  image?: File | string
}

export type AdminBook = {
  id: number,
  title: string,
  description: string,
  author: string,
  price: number,
  stock: number,
  category: string,
  available: boolean,
}
