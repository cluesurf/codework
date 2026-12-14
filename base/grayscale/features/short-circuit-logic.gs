let mut probeCount: i32 = 0;

fn safeDivides(divisor: i32, dividend: i32) -> bool {
  return divisor != 0 && (dividend % divisor == 0);
}

fn probeSideEffect() -> bool {
  probeCount = probeCount + 1;
  return true;
}

fn main() -> i32 {
  let a: bool = safeDivides(0, 10);
  let b: bool = true || probeSideEffect();
  if !a && b && probeCount == 0 {
    return 0;
  }
  return 1;
}
