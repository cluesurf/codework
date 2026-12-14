int fact(int n) => n <= 1 ? 1 : n * fact(n - 1);

void main() {
  print('Hello, World! - Rayyan Anwar');
  var a = 0, b = 1;
  final out = <int>[];
  for (var i = 0; i < 10; i++) {
    out.add(a);
    final t = a + b;
    a = b;
    b = t;
  }
  print('Fibonacci(10): ${out.join(' ')}');
  print('Factorial(5): ${fact(5)}');
}
