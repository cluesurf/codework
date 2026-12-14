use vstd::prelude::*;

verus! {

pub fn first_or_default<T: Copy>(items: &[T], fallback: T) -> (result: T)
    ensures
        items@.len() > 0 ==> result == items@[0],
        items@.len() == 0 ==> result == fallback,
{
    if items.len() > 0 {
        items[0]
    } else {
        fallback
    }
}

} // verus!

fn main() {
    assert_eq!(first_or_default(&[10, 20], 0), 10);
    let empty: [&str; 0] = [];
    assert_eq!(first_or_default(&empty, "none"), "none");
}
