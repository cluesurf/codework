@unmanaged
class CounterSlot {
  count: i32;

  constructor(count: i32) {
    this.count = count;
  }
}

export function mutateThroughRawPointer(): i32 {
  const slot = new CounterSlot(10);
  const address: usize = changetype<usize>(slot);
  store<i32>(address + offsetof<CounterSlot>("count"), 25);
  const updated: i32 = slot.count;
  heap.free(address);
  return updated;
}

assert(mutateThroughRawPointer() == 25);
