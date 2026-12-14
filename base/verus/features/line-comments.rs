use vstd::prelude::*;

verus! {

// Compute twice the input integer with static overflow protection.
pub fn double_value(n: i64) -> (result: i64)
    requires
        i64::MIN / 2 <= n <= i64::MAX / 2,
    ensures
        result == 2 * n,
{
    n * 2 // Multiply n by 2 and return the product directly.
}

} // verus!

fn main() {
    assert_eq!(double_value(6), 12);
    assert_eq!(double_value(-3), -6);
}
