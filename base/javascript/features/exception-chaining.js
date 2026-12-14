class ParseError extends Error {}
class ConfigError extends Error {}

function parsePort(text) {
  if (!/^\d+$/.test(text)) {
    throw new ParseError(`Invalid integer: ${text}`)
  }
  return Number.parseInt(text, 10)
}

function loadConfigPort(text) {
  try {
    return parsePort(text)
  } catch (error) {
    throw new ConfigError('Failed to load port', { cause: error })
  }
}

console.log(loadConfigPort('8080'))
try {
  loadConfigPort('abc')
} catch (error) {
  console.log(error instanceof ConfigError, error.cause instanceof ParseError)
}
