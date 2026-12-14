// Bitwise AND, OR, XOR, and 4-bit masked NOT on integer bitmasks
let mask_a = 0b1100
let mask_b = 0b1010

let both = mask_a & mask_b
let either = mask_a | mask_b
let exclusive = mask_a ^ mask_b
let inverted = (~mask_a) & 0b1111

assert both == 8 and either == 14 and exclusive == 6 and inverted == 3
print([both, either, exclusive, inverted])
