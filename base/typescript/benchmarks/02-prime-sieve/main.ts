const limit = Number(process.argv[2] ?? '1000000')

if (limit < 2) {
  console.log('0 0 0')
  process.exit(0)
}

const isPrime = new Uint8Array(limit + 1)
isPrime.fill(1, 2)

for (let p = 2; p * p <= limit; p++) {
  if (isPrime[p]) {
    for (let m = p * p; m <= limit; m += p) {
      isPrime[m] = 0
    }
  }
}

let count = 0
let lastPrime = 0
let sum = 0

for (let i = 2; i <= limit; i++) {
  if (isPrime[i]) {
    count++
    lastPrime = i
    sum += i
  }
}

console.log(`${count} ${lastPrime} ${sum}`)
