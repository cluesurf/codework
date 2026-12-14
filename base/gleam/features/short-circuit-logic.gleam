pub fn safe_divides(divisor: Int, dividend: Int) -> Bool {
  divisor != 0 && dividend % divisor == 0
}

fn unreachable_probe() -> Bool {
  panic as "short-circuit OR should skip the right operand"
}

pub fn demo() -> #(Bool, Bool, Bool) {
  let safe_zero = safe_divides(0, 10)
  let divides = safe_divides(5, 10)
  let skipped = True || unreachable_probe()
  #(safe_zero, divides, skipped)
}
