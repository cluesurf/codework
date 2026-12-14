% MATLAB standard bitwise functions operate on unsigned integer bit patterns
maskA = uint8(0b1100);
maskB = uint8(0b1010);

andResult = bitand(maskA, maskB);
orResult = bitor(maskA, maskB);
xorResult = bitxor(maskA, maskB);
notResult = bitand(bitcmp(maskA), uint8(0b1111));

assert(andResult == 8);
assert(orResult == 14);
assert(xorResult == 6);
assert(notResult == 3);
