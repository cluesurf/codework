function parity(n: int) -> string {
  let label = if (n % 2 == 0) {
    "even"
  } else {
    "odd"
  };
  label
}

function main() -> void {
  log.info(parity(4));
  log.info(parity(7));
}
