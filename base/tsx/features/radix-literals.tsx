export const binary = 0b101010;
export const octal = 0o52;
export const hexadecimal = 0x2A;

export const allEqualFortyTwo =
  binary === 42 && octal === 42 && hexadecimal === 42;

console.log(binary, octal, hexadecimal, allEqualFortyTwo);
