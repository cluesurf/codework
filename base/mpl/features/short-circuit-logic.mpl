let mut probeCount: Int = 0;

fn safeDivides(divisor: Int, dividend: Int) -> Bool {
  return divisor != 0 && (dividend % divisor == 0);
}

fn probeSideEffect() -> Bool {
  probeCount = probeCount + 1;
  return true;
}

let zeroCheck: Bool = safeDivides(0, 10); // false, no division by zero
let skipped: Bool = true || probeSideEffect(); // true, probeCount remains 0
