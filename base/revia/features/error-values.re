re 0.1 compact
unit @formula

fn @divide(%a: int, %b: int) -> result<int, text.utf8> {
  if %b == 0 { return err("#DIV/0!") }
  return ok(%a / %b)
}

fn @compute(%divisor: int) -> result<int, text.utf8> {
  return match @divide(10, %divisor) {
    ok(%q) => ok(%q + 5)
    err(%code) => err(%code)
  }
}

fn @demo() -> (result<int, text.utf8>, result<int, text.utf8>) {
  return (@compute(5), @compute(0))
}
