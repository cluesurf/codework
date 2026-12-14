// TypeScript's built-in numeric literal suffix is `n` for bigint.
// Fixed-width scalars pair literals with TypedArray elements.
export const small = new Uint8Array([255])
export const wide = new BigInt64Array([1000n])
export const ratio = new Float32Array([0.5])

console.log(small.BYTES_PER_ELEMENT, small[0])
console.log(wide.BYTES_PER_ELEMENT, wide[0])
console.log(ratio.BYTES_PER_ELEMENT, ratio[0])
