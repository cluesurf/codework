export function parsePositive(text: string): number {
  const value = Number.parseInt(text, 10)
  if (Number.isNaN(value) || value <= 0) {
    throw new Error(`Expected positive integer, got "${text}"`)
  }
  return value
}

export function safePositive(text: string): number {
  try {
    return parsePositive(text)
  } catch {
    return 0
  }
}

console.log(safePositive('12'))
console.log(safePositive('-4'))
