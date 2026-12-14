import fs from 'node:fs'
import { evaluateLine } from './code.ts'

const filePath = process.argv[2]
if (!filePath) {
  console.error('Usage: test.ts <input_file>')
  process.exit(1)
}

const output: string[] = []
for (const raw of fs.readFileSync(filePath, 'utf8').split(/\r?\n/)) {
  const line = raw.trim()
  if (!line || line.startsWith('#')) continue
  output.push(evaluateLine(line))
}
console.log(output.join('\n'))
