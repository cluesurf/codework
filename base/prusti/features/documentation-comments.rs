use prusti_contracts::*;

/// Doubles the given integer without overflowing.
///
/// # Parameters
/// - `n`: Input integer within `[-1_000_000, 1_000_000]`.
///
/// # Returns
/// Twice `n`, statically verified by Prusti's postcondition.
#[pure]
#[requires(-1_000_000 <= n && n <= 1_000_000)]
#[ensures(result == n * 2)]
pub fn double(n: i32) -> i32 {
    n * 2
}

fn main() {
    assert_eq!(double(6), 12);
}
