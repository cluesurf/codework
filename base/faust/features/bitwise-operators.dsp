// FAUST bitwise operators: `&` (AND), `|` (OR), and `xor` (XOR; `^` is power).
// Bitwise NOT uses `xor` with a mask because `~` is recursive composition.
maskA = 12; // 0b1100
maskB = 10; // 0b1010

bitAnd = maskA & maskB;        // 0b1000 (8)
bitOr = maskA | maskB;         // 0b1110 (14)
bitXor = maskA xor maskB;      // 0b0110 (6)
bitNot4 = (maskA xor 15) & 15; // 0b0011 (3)

process = bitAnd, bitOr, bitXor, bitNot4;
