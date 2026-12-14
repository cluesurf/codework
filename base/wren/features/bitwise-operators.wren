var maskA = 0x0C // 0b1100 (12)
var maskB = 0x0A // 0b1010 (10)

var bitAnd = maskA & maskB
var bitOr = maskA | maskB
var bitXor = maskA ^ maskB
var bitNot = (~maskA) & 0x0F
System.print([bitAnd, bitOr, bitXor, bitNot])
