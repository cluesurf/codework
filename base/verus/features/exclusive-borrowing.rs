use vstd::prelude::*;

verus! {

pub fn append_value(list: &mut Vec<i32>, value: i32)
    ensures
        list@ == old(list)@.push(value),
{
    // Exclusive `&mut` guarantees no simultaneous aliases while mutating in place.
    list.push(value);
}

} // verus!

fn main() {
    let mut items = vec![1, 2];
    append_value(&mut items, 9);
    assert_eq!(items, vec![1, 2, 9]);
}
