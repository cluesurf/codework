// Doubles an integer value and returns the product.
function doubleValue(n: int) -> int {
  2 * n // Multiply input by 2
}

function main() -> void {
  log.info(doubleValue(6));
  log.info(doubleValue(-3));
}
