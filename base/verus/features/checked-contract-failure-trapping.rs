use vstd::prelude::*;

verus! {

pub fn read_verified(items: &[i32; 3], index: usize) -> (value: i32)
    requires
        index < items.len(),
    ensures
        value == items@[index as int],
{
    items[index]
}

} // verus!

pub fn read_element(items: &[i32; 3], index: usize) -> i32 {
    // Runtime slice bounds check panics deterministically for index 5.
    items[index]
}

fn main() {
    let items = [10, 20, 30];
    assert_eq!(read_verified(&items, 1), 20);
    assert_eq!(read_element(&items, 1), 20);
}
