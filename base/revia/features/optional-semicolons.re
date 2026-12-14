re 0.1 compact
unit @pairs

fn @sum_pair(%a: int, %b: int) -> int {
  %left = %a + 1
  %right = %b + 1
  return %left + %right
}

fn @demo() -> int {
  return @sum_pair(4, 6)
}
