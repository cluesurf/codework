use vstd::prelude::*;

verus! {

pub open spec fn spec_odd_square_sum(xs: Seq<i32>) -> int
    decreases xs.len(),
{
    if xs.len() == 0 {
        0
    } else {
        let last = xs.last() as int;
        let term = if last % 2 != 0 { last * last } else { 0 };
        spec_odd_square_sum(xs.drop_last()) + term
    }
}

} // verus!

pub fn odd_square_sum(items: &[i32]) -> i32 {
    items
        .iter()
        .copied()
        .filter(|value| value % 2 != 0)
        .map(|value| value * value)
        .sum()
}

fn main() {
    assert_eq!(odd_square_sum(&[1, 2, 3, 4, 5]), 35);
}
