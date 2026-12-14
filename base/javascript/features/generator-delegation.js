function* inner() {
  yield 1
  yield 2
}

function* allItems() {
  yield 0
  yield* inner()
  yield 3
}

console.log([...allItems()])
