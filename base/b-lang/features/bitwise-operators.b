main() {
  extrn printf;
  auto maskA, maskB, bAnd, bOr, bXor, bNot;
  maskA = 014; /* 0b1100 = 12 */
  maskB = 012; /* 0b1010 = 10 */
  bAnd = maskA & maskB;
  bOr  = maskA | maskB;
  bXor = (maskA | maskB) & (017 - (maskA & maskB));
  bNot = 017 - (maskA & 017);
  printf("%d %d %d %d*n", bAnd, bOr, bXor, bNot);
}
