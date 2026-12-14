import repl from 'node:repl'
import { PassThrough } from 'node:stream'

export function runReplSession(commands: readonly string[]): Promise<string> {
  return new Promise(resolve => {
    const input = new PassThrough()
    const output = new PassThrough()
    let transcript = ''
    output.on('data', chunk => {
      transcript += String(chunk)
    })

    const session = repl.start({ prompt: '', input, output, terminal: false })
    session.on('exit', () => resolve(transcript.trim()))

    for (const command of commands) {
      input.write(`${command}\n`)
    }
    input.end()
  })
}

void runReplSession(['let x = 21', 'x * 2']).then(result => console.log(result))
