functions {
  // Double an integer value and return the product.
  int double_value(int n) {
    return 2 * n; // Multiply input by 2
  }
}

generated quantities {
  int positive_doubled = double_value(6);  // 12
  int negative_doubled = double_value(-3); // -6
}
