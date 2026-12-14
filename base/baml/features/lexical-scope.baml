function makeAddBase() -> (int) -> int {
  let base = 10;
  (x: int) -> { x + base }
}

function callWithShadow(addBase: (int) -> int) -> int {
  let base = 100;
  let _ = base;
  addBase(5)
}

function main() -> void {
  let addBase = makeAddBase();
  log.info(callWithShadow(addBase));
}
