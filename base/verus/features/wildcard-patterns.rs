use vstd::prelude::*;

verus! {

pub fn middle<A, B, C>(triple: (A, B, C)) -> (mid: B)
    ensures
        mid == triple.1,
{
    let (_, y, _) = triple;
    y
}

} // verus!

fn main() {
    assert_eq!(middle((1, 42, 9)), 42);
    assert_eq!(middle(("a", "b", "c")), "b");
}
