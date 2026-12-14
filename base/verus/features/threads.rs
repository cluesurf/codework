use std::thread;
use vstd::prelude::*;

verus! {

pub fn sum_triple(nums: [i32; 3]) -> (total: i32)
    requires
        -1_000_000 <= nums[0] <= 1_000_000,
        -1_000_000 <= nums[1] <= 1_000_000,
        -1_000_000 <= nums[2] <= 1_000_000,
    ensures
        total == nums[0] + nums[1] + nums[2],
{
    nums[0] + nums[1] + nums[2]
}

} // verus!

pub fn threaded_sum(left: [i32; 3], right: [i32; 3]) -> i32 {
    let first = thread::spawn(move || sum_triple(left));
    let second = thread::spawn(move || sum_triple(right));
    first.join().unwrap() + second.join().unwrap()
}

fn main() {
    assert_eq!(threaded_sum([1, 2, 3], [4, 5, 6]), 21);
}
