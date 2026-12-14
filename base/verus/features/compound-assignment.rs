use vstd::prelude::*;

verus! {

pub fn add_five(value: &mut i32)
    requires
        *old(value) <= i32::MAX - 5,
    ensures
        *value == *old(value) + 5,
{
    *value += 5;
}

} // verus!

pub fn bump_slot(counts: &mut [i32], mut get_index: impl FnMut() -> usize) {
    // Evaluates `get_index()` exactly once before adding 5 in place.
    counts[get_index()] += 5;
}

fn main() {
    let mut counts = [10, 20];
    let mut call_counter = 0usize;
    bump_slot(&mut counts, || {
        call_counter += 1;
        1
    });
    assert_eq!(counts, [10, 25]);
    assert_eq!(call_counter, 1);
}
