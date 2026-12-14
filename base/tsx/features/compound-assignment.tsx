export function bumpSlot(counts: number[], getIndex: () => number): number[] {
  counts[getIndex()] += 5;
  return counts;
}

let callCounter = 0;
const counts = [10, 20];
bumpSlot(counts, () => {
  callCounter += 1;
  return 1;
});

console.log(counts, callCounter);
