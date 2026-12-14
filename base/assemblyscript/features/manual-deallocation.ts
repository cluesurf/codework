export function sumManualBuffer(): i32 {
  const count: usize = 4;
  let pointer: usize = heap.alloc(count * sizeof<i32>());
  store<i32>(pointer + 0, 5);
  store<i32>(pointer + 4, 10);
  store<i32>(pointer + 8, 15);
  store<i32>(pointer + 12, 20);

  let total: i32 = 0;
  for (let index: usize = 0; index < count; index++) {
    total += load<i32>(pointer + index * sizeof<i32>());
  }

  heap.free(pointer);
  pointer = 0;
  assert(pointer == 0);
  return total;
}

assert(sumManualBuffer() == 50);
