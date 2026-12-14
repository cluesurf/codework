// Whole-program optimization and cross-package inlining with:
//   moon build --target native --release
pub fn double_val(x : Int) -> Int {
  x * 2
}

fn main {
  println(double_val(21))
}
