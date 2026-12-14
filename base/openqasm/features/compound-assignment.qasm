OPENQASM 3.0;

int[32] callCounter = 0;

def getIndex() -> int[32] {
  callCounter += 1;
  return 1;
}

def bumpSlot(mutable array[int[32], 3] counts) {
  counts[getIndex()] += 5;
}

array[int[32], 3] counts = {10, 20, 30};
bumpSlot(counts);
