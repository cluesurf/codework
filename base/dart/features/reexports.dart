// prelude.dart publicly reexports clamp from math_internal.dart.
import 'math_internal.dart' show clamp;
export 'math_internal.dart' show clamp;

void main() {
  print(clamp(15, 0, 10));
  print(clamp(-2, 0, 10));
}
