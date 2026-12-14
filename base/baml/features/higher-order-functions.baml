function applyTwice(fn: (int) -> int, value: int) -> int {
  fn(fn(value))
}

function main() -> void {
  let plusSix = applyTwice((x: int) -> { x + 3 }, 4);
  let quadrupled = applyTwice((x: int) -> { x * 2 }, 3);
  log.info(plusSix);
  log.info(quadrupled);
}
