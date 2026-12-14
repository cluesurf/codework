import fs from 'node:fs'
import { multiplyMatrices, summarizeMatrix } from './code.mjs'

const filePath = process.argv[2]
if (!filePath) {
  console.error('Usage: test.mjs <input_file>')
  process.exit(1)
}

const tokens = fs.readFileSync(filePath, 'utf8').trim().split(/\s+/)
const size = Number(tokens[0])
const count = size * size
const left = new Float64Array(count)
const right = new Float64Array(count)

for (let i = 0; i < count; i++) left[i] = Number(tokens[1 + i])
for (let i = 0; i < count; i++) right[i] = Number(tokens[1 + count + i])

const product = multiplyMatrices(size, left, right)
const stats = summarizeMatrix(size, product)

console.log(`size ${stats.size}`)
console.log(`trace ${stats.trace.toFixed(6)}`)
console.log(`sum ${stats.sum.toFixed(6)}`)
console.log(
  `corners ${stats.corners[0].toFixed(6)} ${stats.corners[1].toFixed(6)} ${stats.corners[2].toFixed(6)}`,
)
