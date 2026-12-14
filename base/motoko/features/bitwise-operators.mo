let maskA : Nat8 = 0x0C; // binary 1100
let maskB : Nat8 = 0x0A; // binary 1010

let bitAnd : Nat8 = maskA & maskB;
let bitOr : Nat8 = maskA | maskB;
let bitXor : Nat8 = maskA ^ maskB;
// Motoko uses unary ^ for bitwise NOT; mask to 4 bits with & 0x0F.
let bitNot4 : Nat8 = (^maskA) & 0x0F;

assert (bitAnd == 8);
assert (bitOr == 14);
assert (bitXor == 6);
assert (bitNot4 == 3);
