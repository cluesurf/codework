function* filter<T>(source: Iterable<T>, predicate: (value: T) => boolean): Iterable<T> {
  for (const item of source) {
    if (predicate(item)) {
      yield item;
    }
  }
}

function* map<T, U>(source: Iterable<T>, transform: (value: T) => U): Iterable<U> {
  for (const item of source) {
    yield transform(item);
  }
}

export function oddSquareSum(values: Iterable<number>): number {
  let total = 0;
  for (const squared of map(filter(values, (n) => n % 2 !== 0), (n) => n * n)) {
    total += squared;
  }
  return total;
}

console.log(oddSquareSum([1, 2, 3, 4, 5]));
