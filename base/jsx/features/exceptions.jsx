export function parsePositive(text) {
  const value = Number.parseInt(text, 10)
  if (Number.isNaN(value) || value <= 0) {
    throw new RangeError(`Expected positive integer, received "${text}"`)
  }
  return value
}

export function safePositive(text) {
  try {
    return parsePositive(text)
  } catch {
    return 0
  }
}
