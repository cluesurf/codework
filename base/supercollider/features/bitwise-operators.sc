(
var maskA = 2r1100;
var maskB = 2r1010;
[
    maskA & maskB,
    maskA | maskB,
    maskA.bitXor(maskB),
    maskA.bitNot & 2r1111
].postln;
)
