use vstd::prelude::*;

verus! {

pub fn second_value<A, B>(pair: (A, B)) -> (result: B)
    ensures
        result == pair.1,
{
    let (_, second) = pair;
    second
}

} // verus!

fn main() {
    assert_eq!(second_value((10, 42)), 42);
    assert_eq!(second_value(("skip", "keep")), "keep");
}
