function clamp(value: int, low: int, high: int) -> int {
  if (value < low) {
    return low;
  }
  if (value > high) {
    return high;
  }
  value
}

function main() -> void {
  log.info(clamp(15, 0, 10));
  log.info(clamp(-3, 0, 10));
  log.info(clamp(7, 0, 10));
}
