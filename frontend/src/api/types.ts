export interface AuthResponse {
  access_token: string
  message?: string
}

export interface RefreshResponse {
  access_token: string
}

export interface ApiError {
  error?: string
  errors?: string[]
}
