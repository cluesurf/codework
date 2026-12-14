class NumberIterator {
  private readonly items: number[];
  private index: number = 0;

  constructor(items: number[]) {
    this.items = items;
  }

  next(): IteratorResult<number> {
    if (this.index < this.items.length) {
      return { value: this.items[this.index++], done: false };
    }
    return { value: 0, done: true };
  }
}

export function oddSquareSum(items: number[]): number {
  const iterator: NumberIterator = new NumberIterator(items);
  let total: number = 0;
  let step: IteratorResult<number> = iterator.next();
  while (!step.done) {
    if (step.value % 2 !== 0) {
      total += step.value * step.value;
    }
    step = iterator.next();
  }
  return total;
}

console.log(oddSquareSum([1, 2, 3, 4, 5]));
