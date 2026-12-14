const maskA: number = 0b1100;
const maskB: number = 0b1010;

export const bitAnd: number = maskA & maskB;
export const bitOr: number = maskA | maskB;
export const bitXor: number = maskA ^ maskB;
export const bitNot4: number = (~maskA) & 0b1111;

console.log(bitAnd, bitOr, bitXor, bitNot4);
