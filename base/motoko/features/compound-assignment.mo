func bumpSlot(counts : [var Int], getIndex : () -> Nat) {
  counts[getIndex()] += 5;
};

var callCounter : Nat = 0;
let counts : [var Int] = [var 10, 20];

func nextSlot() : Nat {
  callCounter += 1;
  1
};

bumpSlot(counts, nextSlot);
assert (counts[0] == 10 and counts[1] == 25);
assert (callCounter == 1);
