use vstd::prelude::*;
use vstd::slice::slice_subrange;

verus! {

pub fn sum_middle(items: &[i32; 5]) -> (total: i32)
    requires
        forall|k: int| 0 <= k < 5 ==> -1_000_000 <= items@[k] <= 1_000_000,
    ensures
        total == items@[1] + items@[2] + items@[3],
{
    let middle: &[i32] = slice_subrange(items.as_slice(), 1, 4);
    middle[0] + middle[1] + middle[2]
}

} // verus!

fn main() {
    let items = [10, 20, 30, 40, 50];
    assert_eq!(sum_middle(&items), 90);
}
