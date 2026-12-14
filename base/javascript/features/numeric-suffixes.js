// JavaScript provides the `n` suffix for BigInt literals; typed arrays fix byte widths.
const wideLiteral = 1000n
const small = new Uint8Array([255])
const wide = new BigInt64Array([wideLiteral])
const ratio = new Float32Array([0.5])

console.log(typeof wideLiteral, wideLiteral.toString())
console.log(small[0], small.BYTES_PER_ELEMENT)
console.log(wide[0].toString(), wide.BYTES_PER_ELEMENT)
console.log(ratio[0], ratio.BYTES_PER_ELEMENT)
