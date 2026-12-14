const maskA = 0b1100;
const maskB = 0b1010;

const bitAnd = maskA & maskB;
const bitOr = maskA | maskB;
const bitXor = maskA ^ maskB;
const bitNot = (~maskA) & 0b1111;

assert(bitAnd == 8 && bitOr == 14 && bitXor == 6 && bitNot == 3);
writeln((bitAnd, bitOr, bitXor, bitNot));
