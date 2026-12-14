use vstd::prelude::*;

verus! {

pub fn swap_values(left: &mut i32, right: &mut i32)
    ensures
        *left == *old(right),
        *right == *old(left),
{
    let saved = *left;
    *left = *right;
    *right = saved;
}

} // verus!

fn main() {
    let mut alpha = 10;
    let mut beta = 25;
    swap_values(&mut alpha, &mut beta);
    assert_eq!((alpha, beta), (25, 10));
}
