import fs from 'node:fs'
import { countWordFrequencies } from './code.ts'

const filePath = process.argv[2]
const topN = Math.max(0, Number(process.argv[3] ?? '10'))
if (!filePath) {
  console.error('Usage: test.ts <input_file> [top_n]')
  process.exit(1)
}

const bytes = fs.readFileSync(filePath)
const { top, total, unique } = countWordFrequencies(bytes, topN)

const out: string[] = []
for (const [word, count] of top) {
  out.push(`${word} ${count}`)
}
out.push(`total ${total} unique ${unique}`)
console.log(out.join('\n'))
