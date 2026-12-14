export function* fibonacci(): Generator<number, void, unknown> {
  let current = 0;
  let next = 1;
  while (true) {
    yield current;
    [current, next] = [next, current + next];
  }
}

export function take<T>(count: number, sequence: Iterable<T>): T[] {
  const items: T[] = [];
  for (const value of sequence) {
    if (items.length >= count) {
      break;
    }
    items.push(value);
  }
  return items;
}

console.log(take(6, fibonacci()));
