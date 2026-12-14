library "short_circuit_logic";

fn SafeDivides(divisor: i32, dividend: i32) -> bool {
  return divisor != 0 and (dividend % divisor == 0);
}

fn ProbeSideEffect(probe_count: i32*) -> bool {
  *probe_count += 1;
  return true;
}

fn VerifyShortCircuit() -> (bool, bool, i32) {
  var probe_count: i32 = 0;
  let divided: bool = SafeDivides(0, 10);
  let skipped: bool = true or ProbeSideEffect(&probe_count);
  return (divided, skipped, probe_count);
}
