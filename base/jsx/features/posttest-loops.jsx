export function countDigits(n) {
  let value = Math.abs(n)
  let digits = 0
  do {
    digits += 1
    value = Math.trunc(value / 10)
  } while (value > 0)
  return digits
}

export const samples = [countDigits(0), countDigits(4096)]
