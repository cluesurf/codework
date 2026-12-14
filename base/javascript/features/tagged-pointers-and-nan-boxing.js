const QUIET_NAN_TAG = 0x7ff8_0001_0000_0000n
const PAYLOAD_MASK = 0x0000_0000_ffff_ffffn
const TAG_MASK = 0xffff_ffff_0000_0000n

const buffer = new ArrayBuffer(8)
const view = new DataView(buffer)

function encodeInt(value) {
  return QUIET_NAN_TAG | (BigInt(value >>> 0) & PAYLOAD_MASK)
}

function encodeFloat(value) {
  view.setFloat64(0, value, true)
  return view.getBigUint64(0, true)
}

function decode(word) {
  if ((word & TAG_MASK) === QUIET_NAN_TAG) {
    return { kind: 'int', value: Number(word & PAYLOAD_MASK) | 0 }
  }
  view.setBigUint64(0, word, true)
  return { kind: 'float', value: view.getFloat64(0, true) }
}

console.log(decode(encodeInt(42)))
console.log(decode(encodeFloat(3.5)))
