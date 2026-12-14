import fs from 'node:fs'

const filePath = process.argv[2]
const topN = Number(process.argv[3] ?? '10')
if (!filePath) {
  console.error('Usage: main.ts <input_file> [top_n]')
  process.exit(1)
}

const bytes = fs.readFileSync(filePath)
const counts = new Map<string, number>()
let total = 0
let start = -1

function flushWord(end: number): void {
  if (start < 0) return
  let word = ''
  for (let i = start; i < end; i++) {
    let ch = bytes[i]!
    if (ch >= 65 && ch <= 90) ch += 32
    word += String.fromCharCode(ch)
  }
  counts.set(word, (counts.get(word) ?? 0) + 1)
  total++
  start = -1
}

for (let i = 0; i < bytes.length; i++) {
  const ch = bytes[i]!
  if ((ch >= 65 && ch <= 90) || (ch >= 97 && ch <= 122)) {
    if (start < 0) start = i
  } else {
    flushWord(i)
  }
}
flushWord(bytes.length)

const sorted = [...counts.entries()].sort((left, right) => {
  if (right[1] !== left[1]) return right[1] - left[1]
  return left[0] < right[0] ? -1 : left[0] > right[0] ? 1 : 0
})

const out: string[] = []
for (const [word, count] of sorted.slice(0, topN)) {
  out.push(`${word} ${count}`)
}
out.push(`total ${total} unique ${counts.size}`)
console.log(out.join('\n'))
