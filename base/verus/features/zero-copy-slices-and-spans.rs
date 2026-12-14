use std::ptr;
use vstd::prelude::*;
use vstd::slice::slice_subrange;

verus! {

pub fn sum_three(slice: &[i32]) -> (total: i32)
    requires
        slice@.len() == 3,
        forall|k: int| 0 <= k < 3 ==> -1_000_000 <= slice@[k] <= 1_000_000,
    ensures
        total == slice@[0] + slice@[1] + slice@[2],
{
    slice[0] + slice[1] + slice[2]
}

pub fn middle_slice_sum(data: &[i32; 5]) -> (total: i32)
    requires
        forall|k: int| 0 <= k < 5 ==> -1_000_000 <= data@[k] <= 1_000_000,
    ensures
        total == data@[1] + data@[2] + data@[3],
{
    let middle: &[i32] = slice_subrange(data.as_slice(), 1, 4);
    sum_three(middle)
}

} // verus!

fn main() {
    let data = [10, 20, 30, 40, 50];
    let middle = &data[1..4];
    assert_eq!(middle_slice_sum(&data), 90);
    assert!(ptr::eq(&middle[0], &data[1]));
}
