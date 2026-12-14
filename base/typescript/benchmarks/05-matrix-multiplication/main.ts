import fs from 'node:fs'

const filePath = process.argv[2]
if (!filePath) {
  console.error('Usage: main.ts <input_file>')
  process.exit(1)
}

const tokens = fs.readFileSync(filePath, 'utf8').trim().split(/\s+/)
const size = Number(tokens[0])
const count = size * size
const left = new Float64Array(count)
const right = new Float64Array(count)
const product = new Float64Array(count)

for (let i = 0; i < count; i++) left[i] = Number(tokens[1 + i])
for (let i = 0; i < count; i++) right[i] = Number(tokens[1 + count + i])

for (let row = 0; row < size; row++) {
  const rowOffset = row * size
  for (let inner = 0; inner < size; inner++) {
    const scale = left[rowOffset + inner]!
    const rightOffset = inner * size
    for (let col = 0; col < size; col++) {
      product[rowOffset + col] += scale * right[rightOffset + col]!
    }
  }
}

let trace = 0
let sum = 0
for (let i = 0; i < size; i++) trace += product[i * size + i]!
for (let i = 0; i < count; i++) sum += product[i]!
const mid = Math.floor(size / 2)

console.log(`size ${size}`)
console.log(`trace ${trace.toFixed(6)}`)
console.log(`sum ${sum.toFixed(6)}`)
console.log(
  `corners ${product[0]!.toFixed(6)} ${product[mid * size + mid]!.toFixed(6)} ${product[count - 1]!.toFixed(6)}`,
)
