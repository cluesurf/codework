use vstd::prelude::*;

verus! {

pub fn sum_pair(pair: (i32, i32)) -> (sum: i32)
    requires
        -1_000_000 <= pair.0 <= 1_000_000,
        -1_000_000 <= pair.1 <= 1_000_000,
    ensures
        sum == pair.0 + pair.1,
{
    // Irrefutable tuple pattern succeeds in a `let` declaration.
    let (x, y) = pair;
    // Refutable pattern `let Some(v) = Some(x);` fails compilation (E0005).
    x + y
}

} // verus!

fn main() {
    assert_eq!(sum_pair((2, 5)), 7);
}
