// FAUST supports `<<` (left shift) and `>>` (arithmetic right shift) on 32-bit ints.
leftShifted = 3 << 2;         // 12
arithmeticRight = (-16) >> 2; // -4 (preserves sign bit)

// Logical (unsigned) 32-bit right shift clears sign-extended leading bits
logicalRight(x, k) = (x >> k) & ((1 << (32 - k)) - 1);
unsignedRight = logicalRight(-16, 2); // 1073741820

process = leftShifted, arithmeticRight, unsignedRight;
