use std::thread;
use vstd::prelude::*;

verus! {

pub fn sum_three(slice: &[i32; 3]) -> (total: i32)
    requires
        forall|k: int| 0 <= k < 3 ==> -1_000_000 <= slice@[k] <= 1_000_000,
    ensures
        total == slice@[0] + slice@[1] + slice@[2],
{
    slice[0] + slice[1] + slice[2]
}

} // verus!

pub fn parallel_read_sum(values: &[i32; 3]) -> [i32; 2] {
    thread::scope(|scope| {
        let first = scope.spawn(|| sum_three(values));
        let second = scope.spawn(|| sum_three(values));
        [first.join().unwrap(), second.join().unwrap()]
    })
}

// Sharing an unsynchronized `&mut i32` across two spawned threads fails compilation.
fn main() {
    assert_eq!(parallel_read_sum(&[2, 4, 6]), [12, 12]);
}
