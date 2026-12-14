let maskA = 0b1100
let maskB = 0b1010

let andBits = maskA &&& maskB
let orBits = maskA ||| maskB
let xorBits = maskA ^^^ maskB
let notBits = ~~~maskA &&& 0b1111

assert(andBits == 0b1000)
assert(orBits == 0b1110)
assert(xorBits == 0b0110)
assert(notBits == 0b0011)
Console.log((andBits, orBits, xorBits, notBits))
