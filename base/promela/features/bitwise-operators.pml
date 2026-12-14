init {
  byte maskA = 0x0C; // 0b1100
  byte maskB = 0x0A; // 0b1010
  byte rAnd = maskA & maskB;
  byte rOr = maskA | maskB;
  byte rXor = maskA ^ maskB;
  byte rNot = (~maskA) & 0x0F;
  assert(rAnd == 8 && rOr == 14 && rXor == 6 && rNot == 3);
}
