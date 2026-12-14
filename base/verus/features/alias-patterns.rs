use vstd::prelude::*;

verus! {

pub fn inspect(pair: (i32, i32)) -> (result: (i32, (i32, i32)))
    requires
        -1_000_000 <= pair.0 <= 1_000_000,
        -1_000_000 <= pair.1 <= 1_000_000,
    ensures
        result.0 == pair.0 + pair.1,
        result.1 == pair,
{
    match pair {
        whole @ (x, y) => (x + y, whole),
    }
}

} // verus!

fn main() {
    assert_eq!(inspect((3, 7)), (10, (3, 7)));
    assert_eq!(inspect((0, 5)), (5, (0, 5)));
}
