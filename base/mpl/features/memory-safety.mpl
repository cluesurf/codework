fn sumSlice(values: &[Int]) -> Int {
  let mut total: Int = 0;
  for v in values {
    total = total + v;
  }
  return total;
}

let mut pitches: [Int] = [60, 64, 67];
let chordSum: Int = sumSlice(&pitches); // immutable borrow ends here
pitches.push(72); // safe mutation after borrow ends, no GC
