function sumView(buffer) {
  if (!(buffer instanceof Float64Array)) {
    throw new TypeError('Expected a Float64Array view')
  }
  let total = 0
  for (let index = 0; index < buffer.length; index += 1) {
    total += buffer[index]
  }
  return total
}

const raw = new ArrayBuffer(4 * Float64Array.BYTES_PER_ELEMENT)
const view = new Float64Array(raw)
view.set([1.5, 2.5, 3.0, 4.0])

console.log(sumView(view))
