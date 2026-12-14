export let callCounter: number = 0;

export function bumpSlot(counts: number[], getIndex: () => number): void {
  counts[getIndex()] += 5;
}

const counts: number[] = [10, 20];
bumpSlot(counts, (): number => {
  callCounter += 1;
  return 1;
});

console.log(counts, callCounter);
