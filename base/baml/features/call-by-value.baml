function addTenLocally(amount: int) -> int {
  amount = amount + 10;
  amount
}

function main() -> void {
  let price = 50;
  let updated = addTenLocally(price);
  log.info(updated);
  log.info(price);
}
