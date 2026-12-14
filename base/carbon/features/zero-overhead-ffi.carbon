library "zero_overhead_ffi";
import Cpp library "<cmath>";

fn Hypotenuse(x: f64, y: f64) -> f64 {
  // Direct native call to C/C++ hypot with zero marshaling or locks.
  return Cpp.hypot(x, y);
}

fn VerifyFfi() -> (f64, f64) {
  return (Hypotenuse(3.0, 4.0), Hypotenuse(5.0, 12.0));
}
