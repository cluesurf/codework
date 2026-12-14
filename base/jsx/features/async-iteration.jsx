export async function* countUp(limit) {
  for (let current = 1; current <= limit; current += 1) {
    yield await Promise.resolve(current)
  }
}

export async function sumAsyncStream(limit) {
  let total = 0
  for await (const value of countUp(limit)) {
    total += value
  }
  return total
}
