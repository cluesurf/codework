const small = new Int8Array([127])
const port = new Uint16Array([65535])
const counter = new BigInt64Array([1_000_000_000_000n])

console.log(small[0], small.BYTES_PER_ELEMENT)
console.log(port[0], port.BYTES_PER_ELEMENT)
console.log(counter[0].toString(), counter.BYTES_PER_ELEMENT)
