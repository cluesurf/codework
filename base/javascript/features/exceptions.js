function parsePositive(text) {
  const value = Number(text)
  if (!Number.isFinite(value) || value <= 0) {
    throw new Error(`Expected positive number, got ${text}`)
  }
  return value
}

function safePositive(text) {
  try {
    return parsePositive(text)
  } catch {
    return 0
  }
}

console.log(safePositive('12'))
console.log(safePositive('-4'))
