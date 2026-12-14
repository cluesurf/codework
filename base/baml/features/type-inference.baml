function sumDoubled() -> int {
  let values = [1, 2, 3];
  let doubled = values.map((n) -> { n * 2 });
  let total = 0;
  for (let item in doubled) {
    total += item;
  }
  total
}

function main() -> void {
  log.info(sumDoubled());
}
