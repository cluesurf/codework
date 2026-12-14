import { sievePrimes } from './code.mjs'

const limit = Number(process.argv[2] ?? '1000000')
const { count, lastPrime, sum } = sievePrimes(limit)
console.log(`${count} ${lastPrime} ${sum}`)
