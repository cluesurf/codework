let mut callCounter: i32 = 0;

fn getIndex() -> i32 {
  callCounter = callCounter + 1;
  return 1;
}

fn bumpSlot(counts: *mut [i32; 3]) -> void {
  (*counts)[getIndex()] += 5;
}

fn main() -> i32 {
  let mut counts: [i32; 3] = [10, 20, 30];
  bumpSlot(&mut counts);
  // counts[1] is 25 and callCounter is 1
  return counts[1] + callCounter;
}
