export const binary = 0b101010
export const octal = 0o52
export const hexadecimal = 0x2A
export const allEqual = binary === 42 && octal === 42 && hexadecimal === 42

export function RadixSummary() {
  return <output data-equal={allEqual}>{binary}</output>
}
