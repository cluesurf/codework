functions {
  int line_total(int unit_price, int quantity) {
    return unit_price * quantity;
  }
}

generated quantities {
  // stanc verifies argument and return types statically before C++ code generation.
  int total = line_total(15, 3); // 45
}
