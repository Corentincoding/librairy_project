import { jwtDecode } from 'jwt-decode'
import type { JwtPayload } from '../types/Jwt'

export function decodeJwt(token: string): JwtPayload {
  return jwtDecode<JwtPayload>(token)
}
