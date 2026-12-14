export const maskA = 0b1100
export const maskB = 0b1010

export const bitwiseAnd = maskA & maskB
export const bitwiseOr = maskA | maskB
export const bitwiseXor = maskA ^ maskB
export const maskedNotA = ~maskA & 0b1111

console.log(bitwiseAnd, bitwiseOr, bitwiseXor, maskedNotA)
