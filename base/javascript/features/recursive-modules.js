// even.js (paired with odd.js importing { isEven } from './even.js')
import { isOdd } from './odd.js'

export function isEven(value) {
  if (value === 0) {
    return true
  }
  return isOdd(Math.abs(value) - 1)
}

export function describeParity(value) {
  return { even: isEven(value), odd: isOdd(value) }
}
