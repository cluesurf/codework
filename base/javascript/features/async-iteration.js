async function* countUp(limit) {
  for (let i = 1; i <= limit; i += 1) {
    yield await Promise.resolve(i)
  }
}

async function sumAsyncStream(limit) {
  let total = 0
  for await (const value of countUp(limit)) {
    total += value
  }
  return total
}

sumAsyncStream(3).then(total => console.log(total))
