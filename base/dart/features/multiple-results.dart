(int, int) divmod(int dividend, int divisor) {
  return (dividend ~/ divisor, dividend % divisor);
}

void main() {
  final (quotient, remainder) = divmod(17, 5);
  print('($quotient, $remainder)');
}
