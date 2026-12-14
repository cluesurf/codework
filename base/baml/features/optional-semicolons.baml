function sumPair(a: int, b: int) -> int {
  let left = a + 1
  let right = b + 1
  left + right
}

function main() -> void {
  log.info(sumPair(3, 4))
  log.info(sumPair(0, 0))
}
