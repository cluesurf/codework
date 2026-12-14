export const maskA = 0b1100
export const maskB = 0b1010

export const bitwiseResults = {
  and: maskA & maskB,
  or: maskA | maskB,
  xor: maskA ^ maskB,
  notLow4: ~maskA & 0b1111,
}
