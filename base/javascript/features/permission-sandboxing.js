// Deno:    deno run --allow-read=./config.json permission-sandboxing.js
// Node.js: node --permission --allow-fs-read=./config.json permission-sandboxing.js
import { readFile } from 'node:fs/promises'

export async function runSandboxed() {
  const configurationText = await readFile('./config.json', 'utf8')
  try {
    const response = await fetch('https://example.com')
    return { configurationText, status: response.status }
  } catch (error) {
    return { configurationText, error: error.name }
  }
}
