maskA = 0x0c
maskB = 0x0a
bitAnd = maskA & maskB
bitOr  = maskA | maskB
bitXor = maskA ^ maskB
bitNot = (~maskA) & 0x0f
print sprintf("and=%d or=%d xor=%d not=%d", bitAnd, bitOr, bitXor, bitNot)
