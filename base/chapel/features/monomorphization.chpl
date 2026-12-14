proc addPair(left: ?t, right: t): t {
  return left + right;
}

const intSum = addPair(4: int(32), 7: int(32));
const realSum = addPair(1.5: real(64), 3.0: real(64));

assert(intSum == 11 && numBytes(intSum.type) == 4);
assert(realSum == 4.5 && numBytes(realSum.type) == 8);
writeln(intSum, " (", numBytes(intSum.type), " bytes)");
writeln(realSum, " (", numBytes(realSum.type), " bytes)");
