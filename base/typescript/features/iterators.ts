function* filter<T>(source: Iterable<T>, predicate: (value: T) => boolean): IterableIterator<T> {
  for (const item of source) {
    if (predicate(item)) {
      yield item
    }
  }
}

function* map<T, U>(source: Iterable<T>, transform: (value: T) => U): IterableIterator<U> {
  for (const item of source) {
    yield transform(item)
  }
}

export function oddSquareSum(values: Iterable<number>): number {
  const odds = filter(values, value => value % 2 !== 0)
  const squares = map(odds, value => value * value)
  let total = 0
  for (const squared of squares) {
    total += squared
  }
  return total
}

console.log(oddSquareSum([1, 2, 3, 4, 5]))
