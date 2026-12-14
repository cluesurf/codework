use vstd::prelude::*;

verus! {

/// Doubles a bounded integer without overflow.
///
/// # Parameters
/// - `n`: Input integer in `[i64::MIN / 2, i64::MAX / 2]`.
///
/// # Returns
/// Exact value `2 * n`, proven statically by Verus.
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
    assert_eq!(double(6), 12);
}
