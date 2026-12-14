// Native C FFI binding to libc `abs(int)`.
extern "C" fn c_abs(value : Int) -> Int = "abs"

fn main {
  println("\{c_abs(-42)} \{c_abs(17)}")
}
