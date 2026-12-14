init {
  byte maskA = 12; // 0b1100
  byte maskB = 10; // 0b1010
  byte rAnd = maskA & maskB;
  byte rOr  = maskA | maskB;
  byte rXor = maskA ^ maskB;
  byte rNot = (~maskA) & 15;
  assert(rAnd == 8 && rOr == 14 && rXor == 6 && rNot == 3)
}
