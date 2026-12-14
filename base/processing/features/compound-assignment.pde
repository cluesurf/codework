int callCounter = 0;

int getIndex() {
  callCounter++;
  return 1;
}

void bumpSlot(int[] counts) {
  counts[getIndex()] += 5;
}
