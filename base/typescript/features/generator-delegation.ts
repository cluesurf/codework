function* inner(): Generator<number> {
  yield 1
  yield 2
}

function* allItems(): Generator<number> {
  yield 0
  yield* inner()
  yield 3
}

console.log([...allItems()])
