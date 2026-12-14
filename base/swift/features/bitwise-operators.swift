let maskA: UInt8 = 0b1100
let maskB: UInt8 = 0b1010

let bitwiseAnd = maskA & maskB
let bitwiseOr = maskA | maskB
let bitwiseXor = maskA ^ maskB
let bitwiseNot4 = (~maskA) & 0b1111

print(bitwiseAnd, bitwiseOr, bitwiseXor, bitwiseNot4)
