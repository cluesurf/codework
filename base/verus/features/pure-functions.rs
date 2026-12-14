use vstd::prelude::*;

verus! {

// `spec fn` is strictly pure: I/O, global mutation, and exec calls are rejected statically.
pub open spec fn square_sum(a: int, b: int) -> int {
    a * a + b * b
}

pub fn square_sum_exec(a: i64, b: i64) -> (total: i64)
    requires
        -10_000 <= a <= 10_000,
        -10_000 <= b <= 10_000,
    ensures
        total as int == square_sum(a as int, b as int),
{
    a * a + b * b
}

pub proof fn lemma_pure_example() {
    assert(square_sum(3, 4) == 25);
}

} // verus!

fn main() {
    assert_eq!(square_sum_exec(3, 4), 25);
}
