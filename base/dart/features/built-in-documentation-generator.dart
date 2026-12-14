// Generate HTML API reference docs with: dart doc

/// Computes the total price after applying [rate] tax to [price].
///
/// For example, `addTax(100.0, 0.08)` returns `108.0`.
double addTax(double price, double rate) {
  return price * (1.0 + rate);
}

void main() {
  print(addTax(100.0, 0.08));
}
