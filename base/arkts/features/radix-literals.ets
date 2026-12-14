export const fromBinary: number = 0b101010;
export const fromOctal: number = 0o52;
export const fromHex: number = 0x2A;

export const allEqual: boolean =
  fromBinary === 42 && fromOctal === 42 && fromHex === 42;

console.log(fromBinary, fromOctal, fromHex, allEqual);
