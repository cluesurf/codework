extension type const Celsius(double value) {}
extension type const Fahrenheit(double value) {}

bool isBoiling(Celsius temperature) => temperature.value >= 100.0;

void main() {
  print(isBoiling(const Celsius(100.0)));
  // isBoiling(100.0); // Compile-time type error.
  // isBoiling(const Fahrenheit(100.0)); // Compile-time type error.
}
