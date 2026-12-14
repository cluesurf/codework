use std::thread;
use vstd::prelude::*;

verus! {

pub fn left_branch() -> (value: i32)
    ensures
        value == 42,
{
    2 * 21
}

pub fn right_branch() -> (value: i32)
    ensures
        value == 2,
{
    1 + 1
}

} // verus!

pub fn scoped_sum() -> i32 {
    thread::scope(|scope| {
        let first = scope.spawn(left_branch);
        let second = scope.spawn(right_branch);
        first.join().unwrap() + second.join().unwrap()
    })
}

fn main() {
    assert_eq!(scoped_sum(), 44);
}
