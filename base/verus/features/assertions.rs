use vstd::prelude::*;

verus! {

pub fn positive_ratio(numerator: i64, denominator: i64) -> (quotient: i64)
    requires
        denominator > 0,
    ensures
        quotient == numerator / denominator,
{
    assert(denominator > 0);
    numerator / denominator
}

} // verus!

pub fn checked_ratio(numerator: i64, denominator: i64) -> i64 {
    assert!(denominator > 0, "denominator must be positive");
    positive_ratio(numerator, denominator)
}

fn main() {
    assert_eq!(checked_ratio(10, 2), 5);
}
