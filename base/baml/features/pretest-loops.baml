function halvings(n: int) -> int {
  let current = n;
  let count = 0;
  while (current > 1) {
    current = current / 2;
    count += 1;
  }
  count
}

function main() -> void {
  log.info(halvings(16));
  log.info(halvings(1));
}
