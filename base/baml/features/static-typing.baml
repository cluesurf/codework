function lineTotal(unitPrice: int, quantity: int) -> int {
  unitPrice * quantity
}

function main() -> void {
  log.info(lineTotal(15, 3));
}
