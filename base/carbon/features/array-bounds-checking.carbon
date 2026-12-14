library "array_bounds_checking";
import Cpp library "<cstdlib>";

fn ReadAt(numbers: array(i32, 3), index: i32) -> i32 {
  if (index < 0 or index >= 3) {
    Cpp.std.abort();
  }
  return numbers[index];
}

fn VerifyBoundsCheck() -> i32 {
  let numbers: array(i32, 3) = (10, 20, 30);
  // Calling ReadAt(numbers, 5) traps via explicit bounds validation.
  return ReadAt(numbers, 2);
}
