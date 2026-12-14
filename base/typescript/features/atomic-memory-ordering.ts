// Atomics.store and Atomics.load provide sequentially consistent ordering
// (strictly stronger than Release/Acquire) over SharedArrayBuffer slots.
export const PAYLOAD_INDEX = 0
export const READY_INDEX = 1

export function createChannel(): Int32Array {
  return new Int32Array(new SharedArrayBuffer(2 * Int32Array.BYTES_PER_ELEMENT))
}

export function publish(shared: Int32Array, value: number): void {
  Atomics.store(shared, PAYLOAD_INDEX, value)
  Atomics.store(shared, READY_INDEX, 1)
}

export function consume(shared: Int32Array): number {
  while (Atomics.load(shared, READY_INDEX) === 0) {
    // Spin until the producer store becomes visible.
  }
  return Atomics.load(shared, PAYLOAD_INDEX)
}

const channel = createChannel()
publish(channel, 42)
console.log(consume(channel))
