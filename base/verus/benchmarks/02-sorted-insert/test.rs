mod code;

use code::*;
use vstd::prelude::*;

verus! {

fn main() {
    let mut sample: Vec<i64> = Vec::new();
    sample.push(1);
    sample.push(4);
    sample.push(7);

    assert(is_sorted(sample@));

    let updated = insert_sorted(5, &sample);
    assert(is_sorted(updated@));
    assert(updated@.len() == 4);
    assert(updated@.contains(5));
    assert(updated@.contains(4));
}

} // verus!
