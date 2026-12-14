use vstd::prelude::*;

verus! {

pub fn parity(n: i64) -> (label: &'static str)
    ensures
        (n % 2 == 0) ==> label == "even",
        (n % 2 != 0) ==> label == "odd",
{
    let label = if n % 2 == 0 {
        "even"
    } else {
        "odd"
    };
    label
}

} // verus!

fn main() {
    assert_eq!(parity(4), "even");
    assert_eq!(parity(7), "odd");
}
