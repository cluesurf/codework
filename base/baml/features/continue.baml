function sum_positive(items: int[]) -> int {
  let total = 0;
  for (let item in items) {
    if (item < 0) {
      continue;
    }
    total += item;
  }
  total
}

function main() -> void {
  log.info(sum_positive([3, -1, 4, -2, 5]));
  log.info(sum_positive([-5, -1]));
}
