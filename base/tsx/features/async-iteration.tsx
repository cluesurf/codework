export async function* countUp(limit: number): AsyncGenerator<number> {
  for (let current = 1; current <= limit; current += 1) {
    yield await Promise.resolve(current);
  }
}

export async function sumAsyncStream(limit: number): Promise<number> {
  let total = 0;
  for await (const value of countUp(limit)) {
    total += value;
  }
  return total;
}

void Promise.all([sumAsyncStream(3), sumAsyncStream(0)]).then(([first, second]) => {
  console.log(first, second);
});
