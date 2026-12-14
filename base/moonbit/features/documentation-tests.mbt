///|
/// Doubles an integer value. Executed automatically by `moon test`.
///
/// ```mbt check
/// test "double doc example" {
///   assert_eq(double(4), 8)
/// }
/// ```
pub fn double(n : Int) -> Int {
  n * 2
}
