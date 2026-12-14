contract ShortCircuit {
  state {
    probeCount: u64;
  }

  fn safeDivides(divisor: i64, dividend: i64) -> bool {
    return divisor != 0 && (dividend % divisor == 0);
  }

  fn probeSideEffect() -> bool
    writes(probeCount)
  {
    probeCount += 1;
    return true;
  }

  entry verify_logic()
    writes(probeCount)
  {
    guard safeDivides(0, 10) == false;
    let skipped: bool = true || probeSideEffect();
    guard skipped == true;
    guard probeCount == 0;
  }
}
