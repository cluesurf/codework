var callCounter = 0;

proc nextSlot(): int {
  callCounter += 1;
  return 1;
}

proc bumpSlot(ref counts: [] int, getIndex: proc(): int) {
  counts[getIndex()] += 5;
}

var counts = [10, 20];
bumpSlot(counts, nextSlot);

assert(counts[0] == 10 && counts[1] == 25);
assert(callCounter == 1);
writeln(counts, " calls=", callCounter);
