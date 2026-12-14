int maskA = 0b1100
int maskB = 0b1010

int andResult = maskA & maskB
int orResult = maskA | maskB
int xorResult = maskA ^ maskB
int notResult = (~maskA) & 0b1111

assert andResult == 0b1000
assert orResult == 0b1110
assert xorResult == 0b0110
assert notResult == 0b0011
println([andResult, orResult, xorResult, notResult])
