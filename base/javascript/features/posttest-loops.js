function countDigits(value) {
  let remaining = Math.abs(Math.trunc(value))
  let digits = 0
  do {
    remaining = Math.floor(remaining / 10)
    digits += 1
  } while (remaining > 0)
  return digits
}

console.log(countDigits(0))
console.log(countDigits(4096))
