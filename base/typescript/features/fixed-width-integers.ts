export const small = new Int8Array([127])
export const port = new Uint16Array([65535])
export const counter = new BigInt64Array([1_000_000_000_000n])

console.log(small[0], Int8Array.BYTES_PER_ELEMENT)
console.log(port[0], Uint16Array.BYTES_PER_ELEMENT)
console.log(counter[0], BigInt64Array.BYTES_PER_ELEMENT)
