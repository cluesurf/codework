library "generic_types";
import Cpp library "<vector>";

fn FirstOrDefault[T:! type](items: Cpp.std.vector(T), fallback: T) -> T {
  if (items.empty()) {
    return fallback;
  }
  return items[0];
}

fn VerifyGenerics() -> (i32, String) {
  var numbers: Cpp.std.vector(i32) = Cpp.std.vector(i32)();
  numbers.push_back(10);
  numbers.push_back(20);
  var empty_labels: Cpp.std.vector(String) = Cpp.std.vector(String)();
  return (FirstOrDefault(numbers, 0), FirstOrDefault(empty_labels, "none"));
}
