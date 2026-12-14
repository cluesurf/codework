import repl from 'node:repl'
import { PassThrough } from 'node:stream'

const input = new PassThrough()
const output = new PassThrough()
let transcript = ''
output.on('data', (chunk) => {
  transcript += chunk.toString()
})

const session = repl.start({ input, output, prompt: '', terminal: false })
input.write('x = 21\n')
input.write('x * 2\n')
input.end()

session.on('exit', () => {
  const results = transcript.trim().split('\n')
  console.log(results[results.length - 1])
})
