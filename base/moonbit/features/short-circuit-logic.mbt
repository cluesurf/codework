fn safe_divides(divisor : Int, dividend : Int) -> Bool {
  divisor != 0 && dividend % divisor == 0
}

fn main {
  let mut probe_count = 0
  fn probe_side_effect() -> Bool {
    probe_count += 1
    true
  }
  let ok = safe_divides(0, 10)
  let skipped = true || probe_side_effect()
  println("divides=\{ok} skipped=\{skipped} probes=\{probe_count}")
}
