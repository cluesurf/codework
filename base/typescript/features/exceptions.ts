function parsePositive(text: string): number {
  const value = Number(text)
  if (!Number.isFinite(value) || value <= 0) {
    throw new Error(`Expected positive number, got ${text}`)
  }
  return value
}

function safePositive(text: string): number {
  try {
    return parsePositive(text)
  } catch {
    return 0
  }
}

console.log(safePositive('12'))
console.log(safePositive('-4'))
