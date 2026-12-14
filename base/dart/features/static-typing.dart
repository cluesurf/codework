int lineTotal(int unitPrice, int quantity) {
  return unitPrice * quantity;
}

void main() {
  print(lineTotal(15, 3));
  // lineTotal('15', 3); // Compile-time error: String is not assignable to int.
}
