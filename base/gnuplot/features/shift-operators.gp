left = 3 << 2
arithRight = -16 >> 2
logicalRight = (-16 >> 2) & 0x3fffffff
print sprintf("left=%d arith=%d logical=%d", left, arithRight, logicalRight)
