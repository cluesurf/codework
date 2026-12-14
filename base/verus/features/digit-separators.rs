use vstd::prelude::*;

verus! {

pub fn one_million_matches() -> (equal: bool)
    ensures
        equal,
{
    let spaced: u64 = 1_000_000;
    let plain: u64 = 1000000;
    spaced == plain
}

} // verus!

fn main() {
    assert!(one_million_matches());
}
