// Run embedded documentation tests with: cargo test --doc
use vstd::prelude::*;

verus! {

/// Doubles a bounded integer.
///
/// # Examples
/// ```
/// assert_eq!(double(4), 8);
/// ```
pub fn double(n: i64) -> (result: i64)
    requires
        i64::MIN / 2 <= n <= i64::MAX / 2,
    ensures
        result == 2 * n,
{
    n * 2
}

} // verus!

fn main() {
    assert_eq!(double(4), 8);
}
