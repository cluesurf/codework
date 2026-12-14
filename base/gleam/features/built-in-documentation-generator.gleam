// Build browsable HTML API docs with: gleam docs build

/// Computes the total price after applying a fractional tax rate.
///
/// ## Examples
///
/// ```gleam
/// add_tax(100.0, 0.08)
/// // -> 108.0
/// ```
pub fn add_tax(price: Float, rate: Float) -> Float {
  price *. { 1.0 +. rate }
}

pub fn demo() -> Float {
  add_tax(100.0, 0.08)
}
