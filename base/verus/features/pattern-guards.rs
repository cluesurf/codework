use vstd::prelude::*;

verus! {

pub fn compare_pair(pair: (i32, i32)) -> (order: &'static str)
    ensures
        pair.0 == pair.1 ==> order == "equal",
        pair.0 > pair.1 ==> order == "greater",
        pair.0 < pair.1 ==> order == "less",
{
    match pair {
        (x, y) if x == y => "equal",
        (x, y) if x > y => "greater",
        _ => "less",
    }
}

} // verus!

fn main() {
    assert_eq!(compare_pair((3, 3)), "equal");
    assert_eq!(compare_pair((5, 2)), "greater");
    assert_eq!(compare_pair((1, 4)), "less");
}
