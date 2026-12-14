re 0.1 compact
unit @short_circuit

fn @safe_divides(%divisor: int, %dividend: int) -> bool {
  return %divisor != 0 && (%dividend % %divisor == 0)
}

fn @demo() -> (bool, bool, int) {
  mut %probe_count = 0
  %probe = fn() -> bool {
    %probe_count = %probe_count + 1
    return true
  }
  %first = @safe_divides(0, 10)
  %second = true || %probe()
  return (%first, %second, %probe_count)
}
