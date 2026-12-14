// Compile with `--enable threads`. WebAssembly atomics enforce sequential consistency,
// strictly satisfying release-store / acquire-load happens-before ordering.
const sharedBuffer: usize = heap.alloc(8);
const payloadAddress: usize = sharedBuffer;
const readyAddress: usize = sharedBuffer + 4;

export function publishPayload(): void {
  store<i32>(payloadAddress, 42);
  atomic.store<i32>(readyAddress, 1);
}

export function consumePayload(): i32 {
  while (atomic.load<i32>(readyAddress) == 0) {
    // Spin until the producer publishes `ready`.
  }
  return load<i32>(payloadAddress);
}

store<i32>(readyAddress, 0);
publishPayload();
assert(consumePayload() == 42);
heap.free(sharedBuffer);
