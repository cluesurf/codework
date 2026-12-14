function fail(message: string): never {
  throw new Error(message)
}

function requirePositive(value: number): number {
  if (value > 0) {
    return value
  }
  return fail(`Expected positive number, got ${value}`)
}

console.log(requirePositive(8))
