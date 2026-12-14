let callCounter: i32 = 0;

function nextIndex(): i32 {
  callCounter += 1;
  return 1;
}

export function bumpSlot(counts: Array<i32>, getIndex: () => i32): void {
  counts[getIndex()] += 5;
}

const counts: Array<i32> = [10, 20];
bumpSlot(counts, nextIndex);
assert(counts[0] == 10 && counts[1] == 25);
assert(callCounter == 1);
