maskA: int = 0b1100
maskB: int = 0b1010

andBits: int = maskA & maskB
orBits: int = maskA | maskB
xorBits: int = maskA ^ maskB
notBits: int = (~maskA) & 0b1111

assert andBits == 8
assert orBits == 14
assert xorBits == 6
assert notBits == 3
