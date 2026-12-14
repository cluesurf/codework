use std::ops::{Add, Mul};
use vstd::prelude::*;

verus! {

pub open spec fn add_spec(x: int, y: int) -> int {
    x + y
}

pub open spec fn mul_spec(x: int, y: int) -> int {
    x * y
}

pub proof fn lemma_prefix_scaled(a: int, b: int, c: int)
    ensures
        mul_spec(add_spec(a, b), c) == (a + b) * c,
{
}

} // verus!

pub fn compute_scaled(a: i64, b: i64, c: i64) -> i64 {
    Mul::mul(Add::add(a, b), c)
}

fn main() {
    assert_eq!(compute_scaled(3, 4, 5), 35);
    assert_eq!(compute_scaled(2, 6, 3), 24);
}
