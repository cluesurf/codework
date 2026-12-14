let maskA = 0b1100;
let maskB = 0b1010;

let bit_and = maskA & maskB;       // 0b1000 (8)
let bit_or  = maskA | maskB;       // 0b1110 (14)
let bit_xor = maskA ^ maskB;       // 0b0110 (6)
let bit_not = maskA ^ 0b1111;      // 0b0011 (3)

print([bit_and, bit_or, bit_xor, bit_not]);
