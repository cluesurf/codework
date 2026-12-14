; Bitwise AND, OR, XOR, and 4-bit masked NOT in SKILL
let((maskA maskB)
  maskA = 0xC ; 0b1100
  maskB = 0xA ; 0b1010
  printf("and=%d or=%d xor=%d not4=%d\n"
    band(maskA maskB)
    bor(maskA maskB)
    bxor(maskA maskB)
    band(bnot(maskA) 0xF))
)
