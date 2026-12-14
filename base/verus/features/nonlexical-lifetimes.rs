use vstd::prelude::*;

verus! {

pub fn borrow_then_push() -> (items: Vec<i32>)
    ensures
        items@ == seq![10i32, 20i32, 30i32],
{
    let mut items: Vec<i32> = Vec::new();
    items.push(10);
    items.push(20);
    let first: &i32 = &items[0];
    let head: i32 = *first;
    assert(head == 10);
    // The immutable borrow `first` ends right after its last use above.
    items.push(30);
    items
}

} // verus!

fn main() {
    assert_eq!(borrow_then_push(), vec![10, 20, 30]);
}
