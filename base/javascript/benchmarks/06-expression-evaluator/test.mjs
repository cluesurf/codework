import fs from 'node:fs'
import { evaluateLine } from './code.mjs'

const filePath = process.argv[2]
if (!filePath) {
  console.error('Usage: test.mjs <input_file>')
  process.exit(1)
}

const output = []
for (const raw of fs.readFileSync(filePath, 'utf8').split(/\r?\n/)) {
  const line = raw.trim()
  if (!line || line.startsWith('#')) continue
  output.push(evaluateLine(line))
}
console.log(output.join('\n'))
