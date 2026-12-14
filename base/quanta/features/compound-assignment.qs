contract SlotUpdater {
  state {
    callCounter: u64;
  }

  fn getIndex() -> u64
    writes(callCounter)
  {
    callCounter += 1;
    return 1;
  }

  entry bumpSlot()
    writes(callCounter)
  {
    let mut counts: [i64; 3] = [10, 20, 30];
    counts[getIndex()] += 5;
    guard counts[1] == 25;
    guard callCounter == 1;
  }
}
