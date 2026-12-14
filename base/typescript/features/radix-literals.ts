export const binary = 0b101010
export const octal = 0o52
export const hexadecimal = 0x2A
export const allEqual = binary === octal && octal === hexadecimal

console.log(binary, octal, hexadecimal)
console.log(allEqual)
