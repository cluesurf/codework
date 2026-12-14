String formatPrice(
  double amount, {
  String currency = 'USD',
  int roundDigits = 2,
}) {
  return '$currency ${amount.toStringAsFixed(roundDigits)}';
}

void main() {
  print(formatPrice(19.95, currency: 'EUR'));
  // formatPrice(19.95, 'EUR'); // Compile-time error: too many positional arguments.
}
