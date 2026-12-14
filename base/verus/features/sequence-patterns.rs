use vstd::prelude::*;

verus! {

pub open spec fn spec_ends_sum(xs: Seq<i32>) -> int {
    if xs.len() == 0 {
        0
    } else if xs.len() == 1 {
        xs[0] as int
    } else {
        xs[0] as int + xs.last() as int
    }
}

} // verus!

pub fn ends_sum(xs: &[i32]) -> i32 {
    match xs {
        [first, .., last] => first + last,
        [only] => *only,
        [] => 0,
    }
}

fn main() {
    assert_eq!(ends_sum(&[10, 20, 30, 5]), 15);
    assert_eq!(ends_sum(&[9]), 9);
    assert_eq!(ends_sum(&[]), 0);
}
