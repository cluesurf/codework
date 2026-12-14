function* runningTotal(start: number): Generator<number, void, number> {
  let total = start
  while (true) {
    const delta = yield total
    total += delta
  }
}

const gen = runningTotal(10)
console.log([gen.next().value, gen.next(5).value, gen.next(3).value])
