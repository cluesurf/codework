local maskA = 12;  // 0b1100
local maskB = 10;  // 0b1010

{
  bitwiseAnd: maskA & maskB,        // 8  (0b1000)
  bitwiseOr: maskA | maskB,         // 14 (0b1110)
  bitwiseXor: maskA ^ maskB,        // 6  (0b0110)
  maskedNot: (~maskA) & 15,         // 3  (0b0011)
}
