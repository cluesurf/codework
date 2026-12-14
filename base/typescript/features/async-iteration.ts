async function* countUp(limit: number): AsyncGenerator<number> {
  for (let i = 1; i <= limit; i += 1) {
    yield await Promise.resolve(i)
  }
}

async function sumAsyncStream(limit: number): Promise<number> {
  let total = 0
  for await (const value of countUp(limit)) {
    total += value
  }
  return total
}

void sumAsyncStream(3).then(total => console.log(total))
