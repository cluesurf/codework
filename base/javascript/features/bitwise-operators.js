const maskA = 0b1100
const maskB = 0b1010

const andResult = maskA & maskB
const orResult = maskA | maskB
const xorResult = maskA ^ maskB
const notMaskA = ~maskA & 0b1111

console.log(andResult, orResult, xorResult, notMaskA)
