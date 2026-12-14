export function countDigits(n: number): number {
  let remaining = Math.abs(Math.trunc(n))
  let digits = 0
  do {
    digits += 1
    remaining = Math.floor(remaining / 10)
  } while (remaining > 0)
  return digits
}

console.log(countDigits(0))
console.log(countDigits(4096))
