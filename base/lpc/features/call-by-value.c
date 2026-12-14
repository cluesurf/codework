int add_ten_locally(int amount) {
  amount = amount + 10;
  return amount;
}

int *run_demo() {
  int price = 50;
  int updated = add_ten_locally(price);
  return ({ updated, price });
}
