int lineTotal(int unitPrice, int quantity) {
  return unitPrice * quantity;
}

void setup() {
  println(lineTotal(15, 3));
  exit();
}
