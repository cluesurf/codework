import 'stats.dart' show min, max;

void main() {
  print(min(3, 7));
  print(max(3, 7));
  // abs(-3); // Compile-time error: abs is not imported by show min, max.
}
