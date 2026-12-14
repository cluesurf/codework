export class ParseError extends Error {
  override readonly name = 'ParseError'
}

export class ConfigError extends Error {
  override readonly name = 'ConfigError'
}

function parseStrictInt(text: string): number {
  if (!/^\d+$/.test(text)) {
    throw new ParseError(`Invalid integer: ${text}`)
  }
  return Number.parseInt(text, 10)
}

export function loadConfigPort(text: string): number {
  try {
    return parseStrictInt(text)
  } catch (error) {
    throw new ConfigError('Failed to load port', { cause: error })
  }
}

console.log(loadConfigPort('8080'))
try {
  loadConfigPort('abc')
} catch (error) {
  if (error instanceof ConfigError) {
    console.log(error.name, (error.cause as Error).name)
  }
}
