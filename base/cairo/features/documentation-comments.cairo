//! Numeric helper functions documented with Scarb doc comments.

/// Doubles a signed 32-bit integer.
///
/// # Arguments
/// * `value` - The input integer to double.
///
/// # Returns
/// The product `value * 2`.
pub fn double(value: i32) -> i32 {
    value * 2
}

fn main() {
    assert_eq!(double(6), 12);
}
