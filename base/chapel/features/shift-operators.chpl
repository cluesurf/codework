const leftShifted = 3 << 2;
const arithRight = -16 >> 2;
const logicalRight = ((-16): int(32)): uint(32) >> 2;

assert(leftShifted == 12);
assert(arithRight == -4);
assert(logicalRight == 1073741820);
writeln((leftShifted, arithRight, logicalRight));
