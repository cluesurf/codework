#pragma strict_types

int line_total(int unit_price, int quantity) {
  return unit_price * quantity;
}

int run_total() {
  return line_total(15, 3);
}
