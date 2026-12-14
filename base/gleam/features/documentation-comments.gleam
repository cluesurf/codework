//// Numeric helpers documented with Gleam structured doc comments.

/// Doubles an integer value.
///
/// ## Parameters
/// - `n`: the integer to double.
///
/// ## Returns
/// Twice the input integer (`n * 2`).
pub fn double(n: Int) -> Int {
  n * 2
}

pub fn demo() -> Int {
  double(6)
}
