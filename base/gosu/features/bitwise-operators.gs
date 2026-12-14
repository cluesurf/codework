var maskA = 0b1100
var maskB = 0b1010

var bitAnd = maskA & maskB
var bitOr = maskA | maskB
var bitXor = maskA ^ maskB
var bitNot = (~maskA) & 0b1111

print("and=${bitAnd} or=${bitOr} xor=${bitXor} not=${bitNot}")
