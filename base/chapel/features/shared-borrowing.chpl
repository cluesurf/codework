proc sumSharedBorrows(): int {
  var score = 10;
  const ref refA = score;
  const ref refB = score;

  // Mutating through a const ref is rejected at compile time:
  // refA = 20;

  return refA + refB;
}

assert(sumSharedBorrows() == 20);
writeln(sumSharedBorrows());
