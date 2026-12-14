use vstd::prelude::*;

verus! {

pub fn verified_local_sum() -> (total: usize)
    ensures
        total == 44,
{
    let count = 42;
    let buckets = [1, 2];
    count + buckets.len()
}

} // verus!

pub fn summarize() -> usize {
    let count = 42;
    let scores = [1.5, 2.5];
    count + scores.len()
}

fn main() {
    assert_eq!(summarize(), 44);
    assert_eq!(verified_local_sum(), 44);
}
