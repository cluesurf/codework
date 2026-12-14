method Main() {
  var leftShifted: bv32 := (3 as bv32) << 2;
  // Signed arithmetic right shift of -16 by 2 bits equals floor division by 4.
  var arithRight: int := -16 / 4;
  // Unsigned logical right shift of 32-bit two's-complement -16 (0xFFFF_FFF0) by 2.
  var logicalRight: bv32 := (0xFFFF_FFF0 as bv32) >> 2;
  assert leftShifted == 12;
  assert arithRight == -4;
  assert logicalRight == 1073741820;
  print leftShifted, ", ", arithRight, ", ", logicalRight, "\n";
}
