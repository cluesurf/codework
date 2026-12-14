use vstd::prelude::*;

verus! {

#[verifier::external_body]
pub fn read_unchecked(items: &[i32; 3], index: usize) -> (value: i32)
    requires
        index < items.len(),
    ensures
        value == items@[index as int],
{
    // Raw pointer dereference requires an explicit `unsafe` boundary (E0133 outside).
    unsafe { *items.as_ptr().add(index) }
}

} // verus!

fn main() {
    let items = [10, 20, 30];
    assert_eq!(read_unchecked(&items, 2), 30);
}
